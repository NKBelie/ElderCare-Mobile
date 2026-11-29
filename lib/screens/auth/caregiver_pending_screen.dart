import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class CaregiverPendingScreen extends StatefulWidget {
  final String status;

  const CaregiverPendingScreen({super.key, required this.status});

  @override
  State<CaregiverPendingScreen> createState() => _CaregiverPendingScreenState();
}

class _CaregiverPendingScreenState extends State<CaregiverPendingScreen> {
  bool _busy = false;

  Future<void> _verifyOrResend({required bool resend}) async {
    setState(() => _busy = true);

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      if (resend) {
        await user.sendEmailVerification();
      } else {
        await user.reload();
        await FirebaseAuth.instance.currentUser?.getIdToken(true);
      }

      if (!mounted) return;

      final verified = FirebaseAuth.instance.currentUser?.emailVerified == true;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            resend
                ? 'Verification email sent.'
                : verified
                ? 'Email verified.'
                : 'Email not verified yet.',
          ),
        ),
      );

      setState(() {});
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to update verification: $error')),
      );
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final rejected = widget.status == 'rejected';

    final verified = FirebaseAuth.instance.currentUser?.emailVerified == true;

    return Scaffold(
      appBar: AppBar(title: const Text('Caregiver Account')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  rejected ? Icons.block_outlined : Icons.hourglass_top,
                  size: 64,
                  color: const Color(0xFF087F70),
                ),
                const SizedBox(height: 16),
                Text(
                  rejected ? 'Application not approved' : 'Under Review',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  rejected
                      ? 'Please contact support if '
                            'you believe this is an error.'
                      : 'An administrator must approve '
                            'your caregiver account. '
                            'Verify your email address '
                            'before approval.',
                  textAlign: TextAlign.center,
                ),

                if (!rejected) ...[
                  const SizedBox(height: 16),
                  Text(verified ? 'Email verified' : 'Email not yet verified'),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: _busy
                        ? null
                        : () => _verifyOrResend(resend: false),
                    child: const Text('I verified my email — Refresh'),
                  ),
                  TextButton(
                    onPressed: _busy
                        ? null
                        : () => _verifyOrResend(resend: true),
                    child: const Text('Resend verification email'),
                  ),
                ],

                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () => FirebaseAuth.instance.signOut(),
                  icon: const Icon(Icons.logout),
                  label: const Text('Sign Out'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
