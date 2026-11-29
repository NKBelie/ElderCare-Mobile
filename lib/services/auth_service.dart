import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../models/app_user.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  Stream<User?> get authStateChanges => _auth.userChanges();

  User? get currentUser => _auth.currentUser;

  // Register an elder or family member.
  Future<AppUser> registerUser({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
    required UserRole role,
  }) async {
    if (fullName.trim().isEmpty) {
      throw ArgumentError('Full name is required.');
    }

    if (phoneNumber.trim().isEmpty) {
      throw ArgumentError('Phone number is required.');
    }

    if (email.trim().isEmpty) {
      throw ArgumentError('Email is required.');
    }

    if (password.length < 8) {
      throw ArgumentError('Password must contain at least 8 characters.');
    }

    if (role != UserRole.elder && role != UserRole.familyMember) {
      throw ArgumentError('This role requires administrator approval.');
    }

    final normalizedEmail = email.trim().toLowerCase();

    final credential = await _auth.createUserWithEmailAndPassword(
      email: normalizedEmail,
      password: password,
    );

    final firebaseUser = credential.user;

    if (firebaseUser == null) {
      throw StateError('Firebase did not return a user.');
    }

    final user = AppUser(
      id: firebaseUser.uid,
      fullName: fullName.trim(),
      phoneNumber: phoneNumber.trim(),
      email: normalizedEmail,
      role: role,
      status: AccountStatus.active,
      createdAt: DateTime.now().toUtc(),
    );

    await _users.doc(firebaseUser.uid).set(user.toFirestore());

    // Send the initial verification email.
    // If delivery fails, the user can resend it.
    try {
      await firebaseUser.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      // Keep the account. Verification screen provides retry.
      // Avoid logging sensitive information.
      debugPrint('Verification email could not be sent: ${e.code}');
    }

    return user;
  }

  // Login using email and password.
  Future<UserCredential> loginUser({
    required String email,
    required String password,
  }) async {
    return _auth.signInWithEmailAndPassword(
      email: email.trim().toLowerCase(),
      password: password,
    );
  }

  // Reload Firebase user to obtain latest verification status.
  Future<bool> reloadVerificationStatus() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw StateError('No user is signed in.');
    }

    await user.reload();

    return _auth.currentUser?.emailVerified ?? false;
  }

  // Send or resend verification email.
  Future<void> sendVerificationEmail() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw StateError('No user is signed in.');
    }

    await user.reload();

    final refreshedUser = _auth.currentUser;

    if (refreshedUser == null) {
      throw StateError('Your session has expired.');
    }

    if (refreshedUser.emailVerified) {
      return;
    }

    await refreshedUser.sendEmailVerification();
  }

  // Send a password reset email.
  Future<void> resetPassword(String email) async {
    final normalizedEmail = email.trim().toLowerCase();

    if (normalizedEmail.isEmpty) {
      throw ArgumentError('Email address is required.');
    }

    await _auth.sendPasswordResetEmail(email: normalizedEmail);
  }

  // Logout.
  Future<void> logoutUser() async {
    await _auth.signOut();
  }

  // Retrieve the signed-in user's Firestore profile.
  Future<Map<String, dynamic>?> getUserProfile() async {
    final user = _auth.currentUser;

    if (user == null) return null;

    final snapshot = await _users.doc(user.uid).get();

    return snapshot.data();
  }

  // Listen to a user's Firestore profile.
  Stream<DocumentSnapshot<Map<String, dynamic>>> watchUserProfile(
    String userId,
  ) {
    return _users.doc(userId).snapshots();
  }
}
