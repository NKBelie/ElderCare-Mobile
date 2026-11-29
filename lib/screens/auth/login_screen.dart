import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/auth_service.dart';
import 'register_screen.dart';
import 'caregiver_application_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const Color primary = Color(0xFF087F70);
  static const Color darkGreen = Color(0xFF174D42);
  static const Color background = Color(0xFFF3F8F5);

  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final _authService = AuthService();

  bool _loading = false;
  bool _hidePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // ==========================================
  // LOGIN
  // ==========================================

  Future<void> _login() async {
    if (_loading || !_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _loading = true;
    });

    try {
      await _authService.loginUser(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      // AuthGate automatically routes the user
      // according to the Firestore role and status.
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      final message = switch (error.code) {
        'invalid-email' => 'Enter a valid email address.',

        'invalid-credential' ||
        'wrong-password' ||
        'user-not-found' => 'Incorrect email or password.',

        'too-many-requests' => 'Too many attempts. Try again later.',

        'network-request-failed' => 'Check your internet connection.',

        'user-disabled' => 'This account has been disabled.',

        _ => 'Unable to sign in. Please try again.',
      };

      _showMessage(message);
    } catch (error) {
      debugPrint('Login error: $error');

      _showMessage('Something went wrong. Please try again.');
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  // ==========================================
  // RESET PASSWORD
  // ==========================================

  Future<void> _resetPassword() async {
    if (_loading) return;

    final email = _emailController.text.trim();

    if (email.isEmpty || !email.contains('@')) {
      _showMessage('Enter your email address first.');
      return;
    }

    try {
      await _authService.resetPassword(email);

      _showMessage(
        'If the account exists, a password reset '
        'email will be sent.',
      );
    } catch (error) {
      debugPrint('Password reset error: $error');

      _showMessage(
        'Could not process your request. '
        'Please try again later.',
      );
    }
  }

  // ==========================================
  // NAVIGATION
  // ==========================================

  void _openRegistration() {
    if (_loading) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegisterScreen()),
    );
  }

  void _openCaregiverApplication() {
    if (_loading) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CaregiverApplicationScreen()),
    );
  }

  // ==========================================
  // UI
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // =================================
                    // LOGO AND WELCOME
                    // =================================

                    const Icon(
                      Icons.favorite_rounded,
                      size: 76,
                      color: primary,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Welcome to ElderCare Connect',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Keeping elders and families connected.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Color(0xFF61786D)),
                    ),

                    const SizedBox(height: 36),

                    // =================================
                    // EMAIL
                    // =================================
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      decoration: InputDecoration(
                        labelText: 'Email address',
                        prefixIcon: const Icon(Icons.email_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      validator: (value) {
                        final email = value?.trim() ?? '';

                        if (email.isEmpty) {
                          return 'Email is required';
                        }

                        if (!email.contains('@')) {
                          return 'Enter a valid email address';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    // =================================
                    // PASSWORD
                    // =================================
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _hidePassword,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) {
                        if (!_loading) {
                          _login();
                        }
                      },
                      autofillHints: const [AutofillHints.password],
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        suffixIcon: IconButton(
                          tooltip: _hidePassword
                              ? 'Show password'
                              : 'Hide password',
                          icon: Icon(
                            _hidePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                          onPressed: () {
                            setState(() {
                              _hidePassword = !_hidePassword;
                            });
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password is required';
                        }

                        return null;
                      },
                    ),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _loading ? null : _resetPassword,
                        child: const Text('Forgot password?'),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // =================================
                    // SIGN IN BUTTON
                    // =================================
                    SizedBox(
                      height: 56,
                      child: FilledButton(
                        onPressed: _loading ? null : _login,
                        style: FilledButton.styleFrom(
                          backgroundColor: primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: _loading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Sign In',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // =================================
                    // ELDER / FAMILY REGISTRATION
                    // =================================
                    TextButton(
                      onPressed: _loading ? null : _openRegistration,
                      child: const Text(
                        "Don't have an account? Register",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // =================================
                    // CAREGIVER APPLICATION
                    // =================================
                    const Divider(),

                    const SizedBox(height: 12),

                    const Text(
                      'Are you a caregiver?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: darkGreen,
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      height: 56,
                      child: OutlinedButton.icon(
                        onPressed: _loading ? null : _openCaregiverApplication,
                        icon: const Icon(Icons.volunteer_activism),
                        label: const Text(
                          'Apply as a Caregiver',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: primary,
                          side: const BorderSide(color: primary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Caregiver accounts require '
                      'administrator approval.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: Color(0xFF61786D)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
