import 'package:elder_care/repositories/app_user_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/app_user.dart';

/// Email/password account creation + user document creation.
/// Firebase Auth and Firestore are NOT an atomic transaction. If the profile
/// write fails, the Auth user stays signed in so the app can retry recovery.
class AuthRepository {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  AuthRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : auth = auth ?? FirebaseAuth.instance,
      firestore = firestore ?? FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => auth.authStateChanges();
  User? get currentUser => auth.currentUser;

  Future<AppUser> register({
    required String fullName,
    required String phoneNumber,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    if (role != UserRole.elder && role != UserRole.familyMember) {
      throw ArgumentError('Privileged roles cannot self-register');
    }
    if (fullName.trim().isEmpty || phoneNumber.trim().isEmpty) {
      throw ArgumentError('Name and phone number are required');
    }
    if (password.length < 8) throw ArgumentError('Password is too short');

    final credential = await auth.createUserWithEmailAndPassword(
      email: email.trim().toLowerCase(),
      password: password,
    );
    final user = credential.user!;
    final profile = AppUser(
      id: user.uid,
      fullName: fullName.trim(),
      phoneNumber: phoneNumber.trim(),
      email: user.email,
      role: role,
      createdAt: DateTime.now().toUtc(),
    );
    await AppUserRepository(firestore: firestore).create(profile);
    return profile;
  }

  /// Use after a partial registration failure. Only repairs the signed-in
  /// user's own profile and never assigns caregiver/admin roles.
  Future<AppUser> retryMissingProfile({
    required String fullName,
    required String phoneNumber,
    required UserRole role,
  }) async {
    final user = auth.currentUser;
    if (user == null) throw StateError('Sign in first');
    if (role != UserRole.elder && role != UserRole.familyMember) {
      throw ArgumentError('Privileged roles cannot self-register');
    }
    final repository = AppUserRepository(firestore: firestore);
    final existing = await repository.get(user.uid);
    if (existing != null) return existing;
    final profile = AppUser(
      id: user.uid,
      fullName: fullName.trim(),
      phoneNumber: phoneNumber.trim(),
      email: user.email,
      role: role,
      createdAt: DateTime.now().toUtc(),
    );
    await repository.create(profile);
    return profile;
  }

  Future<UserCredential> signIn(String email, String password) =>
      auth.signInWithEmailAndPassword(email: email.trim(), password: password);
  Future<void> signOut() => auth.signOut();
  Future<void> resetPassword(String email) =>
      auth.sendPasswordResetEmail(email: email.trim());
}
