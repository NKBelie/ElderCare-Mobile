import 'package:flutter/material.dart';

class EmailVerificationScreen extends StatefulWidget {
  final String email;
  final VoidCallback? onContinue;
  final VoidCallback? onChangeEmail;

  const EmailVerificationScreen({
    super.key,
    this.email = 'your email address',
    this.onContinue,
    this.onChangeEmail,
  });

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  bool _resendMessageShown = false;

  void _showPreviewMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _handleResend() {
    setState(() {
      _resendMessageShown = true;
    });

    _showPreviewMessage(
      'Email resending will be connected during Firebase integration.',
    );
  }

  void _handleContinue() {
    if (widget.onContinue != null) {
      widget.onContinue!();
    } else {
      _showPreviewMessage(
        'Email verification checking will be connected during Firebase integration.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Navigator.maybePop(context),
                      icon: const Icon(Icons.arrow_back),
                      tooltip: 'Go back',
                    ),
                  ),

                  const SizedBox(height: 32),

                  Container(
                    height: 112,
                    width: 112,
                    decoration: BoxDecoration(
                      color: primaryColor.withValues(alpha: 0.10),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.mark_email_unread_outlined,
                      size: 58,
                      color: primaryColor,
                    ),
                  ),

                  const SizedBox(height: 32),

                  const Text(
                    'Verify your email',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF172B2A),
                    ),
                  ),

                  const SizedBox(height: 14),

                  const Text(
                    'One more step to get started. Please check your '
                    'email for a verification link.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.6,
                      color: Color(0xFF667575),
                    ),
                  ),

                  const SizedBox(height: 28),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE4EBEA)),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.email_outlined,
                          color: primaryColor,
                          size: 28,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Verification email sent to',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF667575),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.email,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF172B2A),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed:
                              widget.onChangeEmail ??
                              () => Navigator.maybePop(context),
                          child: const Text(
                            'Change email address',
                            style: TextStyle(
                              color: primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'What to do next',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF172B2A),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  _buildInstruction(
                    number: '1',
                    title: 'Open your inbox',
                    description: 'Check the inbox of the email address above.',
                  ),

                  const SizedBox(height: 18),

                  _buildInstruction(
                    number: '2',
                    title: 'Find the verification email',
                    description:
                        'Look for an email from ElderCare Connect. '
                        'Check your spam folder if necessary.',
                  ),

                  const SizedBox(height: 18),

                  _buildInstruction(
                    number: '3',
                    title: 'Verify your account',
                    description:
                        'Open the email and follow its verification link.',
                  ),

                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _handleContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "I've verified my email",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Flexible(
                        child: Text(
                          "Didn't receive the email? ",
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF667575),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: _handleResend,
                        child: const Text(
                          'Resend email',
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  if (_resendMessageShown) ...[
                    const SizedBox(height: 4),
                    const Text(
                      'Resend functionality will be enabled '
                      'during Firebase integration.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Color(0xFF667575)),
                    ),
                  ],

                  const SizedBox(height: 20),

                  const Text(
                    'ElderCare Connect',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF82908F),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInstruction({
    required String number,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 34,
          width: 34,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: Color(0xFFE2F2EF),
            shape: BoxShape.circle,
          ),
          child: Text(
            number,
            style: const TextStyle(
              color: primaryColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF172B2A),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Color(0xFF667575),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
