
"use strict";

const {onSchedule} = require("firebase-functions/v2/scheduler");
const {initializeApp} = require("firebase-admin/app");
const {getFirestore, Timestamp} =
    require("firebase-admin/firestore");
const logger = require("firebase-functions/logger");

// ==========================================
// 1. FIREBASE ADMIN INITIALIZATION
// ==========================================

initializeApp();

const db = getFirestore();

// ==========================================
// 2. CONFIGURATION
// ==========================================

const GRACE_MINUTES = 15;
const PAGE_SIZE = 100;
const KIGALI_OFFSET_MS = 2 * 60 * 60 * 1000;

// ==========================================
// 3. KIGALI DATE AND TIME
// ==========================================

/**
 * Converts a UTC date into Kigali-local date information.
 *
 * Rwanda uses UTC+2 throughout the year.
 *
 * @param {Date} date Current UTC date.
 * @return {{date: string, minuteOfDay: number}} Local date data.
 */
function kigaliParts(date) {
  const local = new Date(
      date.getTime() + KIGALI_OFFSET_MS,
  );

  const year = local.getUTCFullYear();

  const month = String(
      local.getUTCMonth() + 1,
  ).padStart(2, "0");

  const day = String(
      local.getUTCDate(),
  ).padStart(2, "0");

  return {
    date: `${year}-${month}-${day}`,
    minuteOfDay:
        local.getUTCHours() * 60 +
        local.getUTCMinutes(),
  };
}

// ==========================================
// 4. VALIDATE CHECK-IN SCHEDULE
// ==========================================

/**
 * Validates an elder's enabled daily check-in schedule.
 *
 * @param {Object} schedule Firestore schedule data.
 * @param {string} elderId Elder Firebase UID.
 * @return {boolean} True when the schedule is valid.
 */
function validSchedule(schedule, elderId) {
  if (!schedule || typeof schedule !== "object") {
    return false;
  }

  return (
    schedule.id === elderId &&
    schedule.elderId === elderId &&
    schedule.enabled === true &&
    schedule.timeZone === "Africa/Kigali" &&
    Number.isInteger(schedule.startMinuteOfDay) &&
    Number.isInteger(schedule.endMinuteOfDay) &&
    schedule.startMinuteOfDay >= 0 &&
    schedule.startMinuteOfDay < 1440 &&
    schedule.endMinuteOfDay >
        schedule.startMinuteOfDay &&
    schedule.endMinuteOfDay <= 1440
  );
}

// ==========================================
// 5. VALIDATE CHECK-IN RECORD
// ==========================================

/**
 * Validates an existing daily check-in.
 *
 * Checks record identity, date, and timestamp.
 *
 * @param {Object} data Firestore check-in data.
 * @param {string} elderId Elder Firebase UID.
 * @param {string} localDate Expected Kigali date.
 * @param {Object} schedule Current check-in schedule.
 * @return {boolean} True when the check-in is valid.
 */
function validCheckIn(data, elderId, localDate, schedule) {
  if (!data || !schedule) {
    return false;
  }

  if (
    data.elderId !== elderId ||
    data.scheduleId !== elderId ||
    data.localDate !== localDate ||
    data.method !== "self" ||
    data.recordedByUserId !== elderId
  ) {
    return false;
  }

  if (
    !data.checkedInAt ||
    typeof data.checkedInAt.toDate !== "function"
  ) {
    return false;
  }

  const recordedAt = data.checkedInAt.toDate();
  const recordedLocal = kigaliParts(recordedAt);

  if (recordedLocal.date !== localDate) {
    return false;
  }

  return (
    recordedLocal.minuteOfDay >=
        schedule.startMinuteOfDay &&
    recordedLocal.minuteOfDay <
        schedule.endMinuteOfDay
  );
}

// ==========================================
// 6. PROCESS ONE ELDER
// ==========================================

/**
 * Processes an elder's daily check-in schedule.
 *
 * If the window has ended and no valid check-in
 * exists, creates one missed-check-in alert.
 *
 * @param {FirebaseFirestore.QueryDocumentSnapshot} scheduleDoc
 *   Firestore schedule document.
 * @param {Date} now Current server time.
 * @return {Promise<string>} Processing result.
 */
async function processElder(scheduleDoc, now) {
  const elderId = scheduleDoc.id;
  const schedule = scheduleDoc.data();
  const current = kigaliParts(now);

  if (!validSchedule(schedule, elderId)) {
    return "invalid_or_disabled";
  }

  const endWithGrace =
      schedule.endMinuteOfDay + GRACE_MINUTES;

  // Midnight rollover handling is not yet supported.
  if (endWithGrace >= 1440) {
    return "midnight_window_not_supported";
  }

  // Wait until the grace period ends.
  if (current.minuteOfDay < endWithGrace) {
    return "not_due";
  }

  const checkInId = `${elderId}_${current.date}`;
  const alertId = `missed_${elderId}_${current.date}`;

  const scheduleRef = db
      .collection("check_in_schedules")
      .doc(elderId);

  const checkInRef = db
      .collection("check_ins")
      .doc(checkInId);

  const alertRef = db
      .collection("alerts")
      .doc(alertId);

  const result = await db.runTransaction(
      async (transaction) => {
        // Read all required documents before writing.
        const scheduleSnap =
            await transaction.get(scheduleRef);

        const checkInSnap =
            await transaction.get(checkInRef);

        const alertSnap =
            await transaction.get(alertRef);

        if (!scheduleSnap.exists) {
          return "schedule_missing";
        }

        const latestSchedule = scheduleSnap.data();

        if (!validSchedule(latestSchedule, elderId)) {
          return "schedule_invalid_or_disabled";
        }

        const latestEnd =
            latestSchedule.endMinuteOfDay +
            GRACE_MINUTES;

        if (
          latestEnd >= 1440 ||
          current.minuteOfDay < latestEnd
        ) {
          return "not_due";
        }

        // Avoid duplicate daily alerts.
        if (alertSnap.exists) {
          return "already_recorded";
        }

        // Check for a valid recorded check-in.
        if (
          checkInSnap.exists &&
          validCheckIn(
              checkInSnap.data(),
              elderId,
              current.date,
              latestSchedule,
          )
        ) {
          return "checked_in";
        }

        // No valid check-in exists.
        // Create an alert from the trusted backend.
        transaction.create(alertRef, {
          id: alertId,
          elderId: elderId,
          localDate: current.date,
          scheduleId: elderId,

          type: "missedCheckIn",
          status: "open",

          message:
              "Scheduled daily check-in was not recorded.",

          scheduledStartMinute:
              latestSchedule.startMinuteOfDay,

          scheduledEndMinute:
              latestSchedule.endMinuteOfDay,

          detectedAt: Timestamp.fromDate(now),
          createdAt: Timestamp.fromDate(now),

          source: "scheduledDetector",

          notificationStatus: "notSent",
        });

        return "created";
      },
  );

  return result;
}

// ==========================================
// 7. SCHEDULED MISSED CHECK-IN DETECTOR
// ==========================================

/**
 * Scheduled function for missed check-in detection.
 *
 * Runs every five minutes and checks enabled
 * elder schedules in Firestore.
 */
exports.detectMissedCheckIns = onSchedule(
    {
      schedule: "every 5 minutes",
      timeZone: "Africa/Kigali",
      region: "europe-west1",
      memory: "256MiB",
      maxInstances: 1,
      timeoutSeconds: 540,
    },
    async () => {
      const now = new Date();
      const current = kigaliParts(now);

      logger.info("Starting missed check-in scan", {
        localDate: current.date,
        minuteOfDay: current.minuteOfDay,
      });

      let lastDoc = null;
      let processed = 0;
      let created = 0;
      let failures = 0;
      let hasMorePages = true;

      while (hasMorePages) {
        let query = db
            .collection("check_in_schedules")
            .orderBy("__name__")
            .limit(PAGE_SIZE);

        if (lastDoc !== null) {
          query = query.startAfter(lastDoc);
        }

        const page = await query.get();

        if (page.empty) {
          break;
        }

        for (const doc of page.docs) {
          try {
            const result = await processElder(
                doc,
                now,
            );

            processed++;

            if (result === "created") {
              created++;
            }

            logger.info("Elder schedule processed", {
              elderId: doc.id,
              result: result,
            });
          } catch (error) {
            failures++;

            logger.error(
                "Schedule processing failed",
                {
                  elderId: doc.id,
                  error: String(error),
                },
            );
          }
        }

        lastDoc = page.docs[page.docs.length - 1];

        hasMorePages = page.size === PAGE_SIZE;
      }

      logger.info("Missed check-in scan finished", {
        processed: processed,
        created: created,
        failures: failures,
      });

      if (failures > 0) {
        throw new Error(
            `${failures} schedules failed processing`,
        );
      }
    },
);

// ==========================================
// 8. CAREGIVER CLOUD FUNCTIONS
// ==========================================

// Import caregiver functions from their own file.
const caregiverAccounts = require("./caregiver_accounts");

// Submit caregiver registration application.
exports.submitCaregiverApplication =
    caregiverAccounts.submitCaregiverApplication;

// Administrator approves or rejects applications.
exports.reviewCaregiverApplication =
    caregiverAccounts.reviewCaregiverApplication;
