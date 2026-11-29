import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../services/auth_service.dart';
import '../admin/admin_dashboard_screen.dart';
import '../caregiver/caregiver_dashboard_screen.dart';
import '../family/family_dashboard_screen.dart';
import '../onboarding/elder_onboarding_flow.dart';

import 'caregiver_application_screen.dart';
import 'caregiver_pending_screen.dart';
import 'email_verification_screen.dart';
import 'login_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, authSnapshot) {
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const _LoadingScreen();
        }

        if (authSnapshot.hasError) {
          return const _StatusScreen(
            message: 'Unable to check authentication.',
          );
        }

        final user = authSnapshot.data;

        if (user == null) {
          return const LoginScreen();
        }

        // Reloading verification status is also supported
        // by the userChanges stream.
        if (!user.emailVerified) {
          return const EmailVerificationScreen();
        }

        return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          key: ValueKey('profile_${user.uid}'),
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .snapshots(),
          builder: (context, profileSnapshot) {
            if (profileSnapshot.connectionState == ConnectionState.waiting) {
              return const _LoadingScreen();
            }

            if (profileSnapshot.hasError) {
              debugPrint('Profile read failed: ${profileSnapshot.error}');

              return const _StatusScreen(
                message: 'Unable to load your account. Check your connection.',
              );
            }

            final profile = profileSnapshot.data?.data();

            if (profile == null) {
              return const _StatusScreen(
                message:
                    'Account setup is incomplete. '
                    'If you started a caregiver application, finish it below.',
                showCompleteApplication: true,
              );
            }

            if (profile['id'] != user.uid) {
              return const _StatusScreen(message: 'Account identity mismatch.');
            }

            final role = profile['role'];
            final status = profile['status'];

            if (role == 'caregiver' &&
                (status == 'pending' || status == 'rejected')) {
              return CaregiverPendingScreen(status: status as String);
            }

            if (status != 'active') {
              return const _StatusScreen(message: 'Account is not active.');
            }

            switch (role) {
              case 'elder':
                return ElderOnboardingFlow(
                  key: ValueKey(user.uid),
                  userId: user.uid,
                );

              case 'familyMember':
                return const FamilyDashboardScreen();

              case 'caregiver':
                return const CaregiverDashboardScreen();

              case 'admin':
                return const AdminDashboardScreen();

              default:
                return const _StatusScreen(
                  message: 'Unrecognized account role.',
                );
            }
          },
        );
      },
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator(color: Color(0xFF087F70))),
    );
  }
}

class _StatusScreen extends StatelessWidget {
  final String message;
  final bool showCompleteApplication;

  const _StatusScreen({
    required this.message,
    this.showCompleteApplication = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ElderCare Connect')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.info_outline,
                size: 60,
                color: Color(0xFF087F70),
              ),
              const SizedBox(height: 16),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
              if (showCompleteApplication) ...[
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CaregiverApplicationScreen(),
                      ),
                    );
                  },
                  child: const Text('Complete Caregiver Application'),
                ),
              ],
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () => AuthService().logoutUser(),
                icon: const Icon(Icons.logout),
                label: const Text('Sign Out'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
