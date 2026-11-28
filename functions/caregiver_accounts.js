"use strict";

/* eslint max-len: off */

const {onCall, HttpsError} = require("firebase-functions/v2/https");
const {getAuth} = require("firebase-admin/auth");
const {getFirestore, FieldValue} = require("firebase-admin/firestore");
const logger = require("firebase-functions/logger");

const REGION = "europe-west1";
const OPTIONS = {region: REGION, maxInstances: 5};

/**
 * Validate a text field.
 * @param {unknown} value Input value.
 * @param {number} max Maximum length.
 * @return {string} Cleaned text.
 */
function requiredText(value, max) {
  if (typeof value !== "string") {
    throw new HttpsError("invalid-argument", "Invalid form data.");
  }

  const text = value.trim().replace(/\s+/g, " ");

  if (!text || text.length > max) {
    throw new HttpsError(
        "invalid-argument",
        "Invalid form data length.",
    );
  }

  return text;
}

/**
 * Verify trusted administrator authorization.
 * @param {object} request Callable function request.
 * @return {Promise<string>} Administrator UID.
 */
async function requireAdmin(request) {
  const uid = request.auth && request.auth.uid;

  if (!uid || request.auth.token.admin !== true) {
    throw new HttpsError(
        "permission-denied",
        "Admin authorization required.",
    );
  }

  const profile = await getFirestore()
      .collection("users")
      .doc(uid)
      .get();

  if (!profile.exists ||
      profile.get("role") !== "admin" ||
      profile.get("status") !== "active") {
    throw new HttpsError(
        "permission-denied",
        "Admin profile is not active.",
    );
  }

  return uid;
}

/**
 * Submit a caregiver application.
 * The authenticated UID and email come from Firebase Auth.
 */
exports.submitCaregiverApplication = onCall(
    OPTIONS,
    async (request) => {
      const uid = request.auth && request.auth.uid;

      if (!uid) {
        throw new HttpsError(
            "unauthenticated",
            "Sign in first.",
        );
      }

      const input = request.data || {};

      const fullName = requiredText(input.fullName, 100);
      const phoneNumber = requiredText(input.phoneNumber, 30);

      if (!/^\+?[0-9 ()-]{7,30}$/.test(phoneNumber)) {
        throw new HttpsError(
            "invalid-argument",
            "Enter a valid phone number.",
        );
      }

      const authUser = await getAuth().getUser(uid);

      if (authUser.disabled || !authUser.email) {
        throw new HttpsError(
            "failed-precondition",
            "An enabled email account is required.",
        );
      }

      const db = getFirestore();

      const profileRef = db.collection("users").doc(uid);

      const applicationRef = db
          .collection("caregiver_applications")
          .doc(uid);

      const result = await db.runTransaction(async (tx) => {
        const profile = await tx.get(profileRef);
        const application = await tx.get(applicationRef);

        if (profile.exists || application.exists) {
          if (profile.exists &&
              application.exists &&
              profile.get("role") === "caregiver" &&
              profile.get("status") === "pending" &&
              application.get("status") === "pending") {
            return {
              status: "pending",
              alreadySubmitted: true,
            };
          }

          throw new HttpsError(
              "failed-precondition",
              "An account or application already exists.",
          );
        }

        const createdAt = FieldValue.serverTimestamp();

        tx.create(profileRef, {
          id: uid,
          fullName,
          phoneNumber,
          email: authUser.email,
          role: "caregiver",
          status: "pending",
          createdAt,
        });

        tx.create(applicationRef, {
          id: uid,
          caregiverId: uid,
          fullName,
          phoneNumber,
          email: authUser.email,
          status: "pending",
          createdAt: FieldValue.serverTimestamp(),
          reviewedAt: null,
          reviewedBy: null,
        });

        return {
          status: "pending",
          alreadySubmitted: false,
        };
      });

      logger.info("Caregiver application recorded", {
        uid,
        status: result.status,
      });

      return result;
    },
);

/**
 * Approve or reject a pending caregiver application.
 * Only a trusted administrator may perform this action.
 */
exports.reviewCaregiverApplication = onCall(
    OPTIONS,
    async (request) => {
      const adminUid = await requireAdmin(request);
      const data = request.data || {};

      const caregiverId = requiredText(
          data.caregiverId,
          128,
      );

      const decision = data.decision;

      if (!/^[A-Za-z0-9_-]+$/.test(caregiverId) ||
          !["approve", "reject"].includes(decision)) {
        throw new HttpsError(
            "invalid-argument",
            "Invalid review request.",
        );
      }

      if (caregiverId === adminUid) {
        throw new HttpsError(
            "failed-precondition",
            "Cannot review your own account.",
        );
      }

      const candidate = await getAuth().getUser(caregiverId);

      if (candidate.disabled) {
        throw new HttpsError(
            "failed-precondition",
            "Account is disabled.",
        );
      }

      if (decision === "approve" && !candidate.emailVerified) {
        throw new HttpsError(
            "failed-precondition",
            "Caregiver must verify their email first.",
        );
      }

      const db = getFirestore();

      const applicationRef = db
          .collection("caregiver_applications")
          .doc(caregiverId);

      const profileRef = db
          .collection("users")
          .doc(caregiverId);

      const auditRef = db
          .collection("activity_logs")
          .doc();

      const result = await db.runTransaction(async (tx) => {
        const application = await tx.get(applicationRef);
        const profile = await tx.get(profileRef);

        if (!application.exists ||
            !profile.exists ||
            application.get("status") !== "pending" ||
            profile.get("role") !== "caregiver" ||
            profile.get("status") !== "pending" ||
            application.get("caregiverId") !== caregiverId) {
          throw new HttpsError(
              "failed-precondition",
              "Application is no longer pending.",
          );
        }

        const nextStatus =
            decision === "approve" ? "active" : "rejected";

        tx.update(profileRef, {
          status: nextStatus,
        });

        tx.update(applicationRef, {
          status: decision === "approve" ?
              "approved" :
              "rejected",
          reviewedAt: FieldValue.serverTimestamp(),
          reviewedBy: adminUid,
        });

        tx.create(auditRef, {
          actorId: adminUid,
          targetId: caregiverId,
          event: decision === "approve" ?
              "caregiverApproved" :
              "caregiverRejected",
          createdAt: FieldValue.serverTimestamp(),
        });

        return {status: nextStatus};
      });

      logger.info("Caregiver application reviewed", {
        adminUid,
        caregiverId,
        decision,
      });

      return result;
    },
);
