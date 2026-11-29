"use strict";

const {initializeApp, applicationDefault} =
    require("../functions/node_modules/firebase-admin/app");

const {getAuth} =
    require("../functions/node_modules/firebase-admin/auth");

const {getFirestore} =
    require("../functions/node_modules/firebase-admin/firestore");

/**
 * Provision a trusted, verified administrator.
 */
async function main() {
  const uid = process.env.ADMIN_UID;
  const expectedEmail = process.env.ADMIN_EMAIL;
  const projectId = process.env.FIREBASE_PROJECT_ID;

  if (!uid || !expectedEmail || !projectId ||
      !process.env.GOOGLE_APPLICATION_CREDENTIALS) {
    throw new Error(
        "Set ADMIN_UID, ADMIN_EMAIL, FIREBASE_PROJECT_ID " +
        "and GOOGLE_APPLICATION_CREDENTIALS.",
    );
  }

  initializeApp({
    credential: applicationDefault(),
    projectId,
  });

  const auth = getAuth();
  const db = getFirestore();

  const user = await auth.getUser(uid);

  if (
    user.email !== expectedEmail ||
    !user.emailVerified ||
    user.disabled
  ) {
    throw new Error(
        "UID/email mismatch, unverified email, " +
        "or disabled account.",
    );
  }

  const profileRef = db.collection("users").doc(uid);
  const existing = await profileRef.get();

  if (
    existing.exists &&
    existing.get("role") !== "admin"
  ) {
    throw new Error(
        "Use a dedicated administrator account, " +
        "not an existing elder or family account.",
    );
  }

  const existingClaims = user.customClaims || {};

  await auth.setCustomUserClaims(uid, {
    ...existingClaims,
    admin: true,
  });

  await profileRef.set({
    id: uid,
    email: user.email,
    role: "admin",
    status: "active",
    fullName:
        user.displayName || "ElderCare Administrator",
    phoneNumber: user.phoneNumber || "Not provided",
    createdAt: user.metadata.creationTime,
  });

  console.log(
      "Administrator provisioned for project:",
      projectId,
      "UID:",
      uid,
  );
}

main().catch((error) => {
  console.error(error.message);
  process.exitCode = 1;
});
