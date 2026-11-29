import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  bool _notificationsEnabled = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  bool _emailUpdatesEnabled = false;

  String _selectedLanguage = 'English';

  void _showLanguageDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Select language'),
          content: RadioGroup<String>(
            groupValue: _selectedLanguage,
            onChanged: (value) {
              if (value == null) return;

              setState(() => _selectedLanguage = value);
              Navigator.pop(dialogContext);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Language preference set to $value (demo only).',
                  ),
                ),
              );
            },
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<String>(value: 'English', title: Text('English')),
                RadioListTile<String>(
                  value: 'Kinyarwanda',
                  title: Text('Kinyarwanda'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showInformation(String title, String message) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'Settings',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: Color(0xFF172B2A),
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildIntroduction(),
                  const SizedBox(height: 22),
                  _buildSection(
                    title: 'Notifications',
                    subtitle: 'Manage how you receive updates',
                    children: [
                      _buildSwitchTile(
                        icon: Icons.notifications_active_outlined,
                        title: 'Push notifications',
                        subtitle: 'Receive important app alerts',
                        value: _notificationsEnabled,
                        onChanged: (value) {
                          setState(() => _notificationsEnabled = value);
                        },
                      ),
                      _buildSwitchTile(
                        icon: Icons.volume_up_outlined,
                        title: 'Notification sounds',
                        subtitle: 'Play a sound for new alerts',
                        value: _soundEnabled,
                        onChanged: (value) {
                          setState(() => _soundEnabled = value);
                        },
                      ),
                      _buildSwitchTile(
                        icon: Icons.vibration_outlined,
                        title: 'Vibration',
                        subtitle: 'Vibrate when notifications arrive',
                        value: _vibrationEnabled,
                        onChanged: (value) {
                          setState(() => _vibrationEnabled = value);
                        },
                      ),
                      _buildSwitchTile(
                        icon: Icons.email_outlined,
                        title: 'Email updates',
                        subtitle: 'Receive updates by email',
                        value: _emailUpdatesEnabled,
                        onChanged: (value) {
                          setState(() => _emailUpdatesEnabled = value);
                        },
                        showDivider: false,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _buildSection(
                    title: 'Preferences',
                    subtitle: 'Personalize your app experience',
                    children: [
                      _buildNavigationTile(
                        icon: Icons.language_outlined,
                        title: 'Language',
                        subtitle: _selectedLanguage,
                        onTap: _showLanguageDialog,
                        showDivider: false,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _buildSection(
                    title: 'Privacy and security',
                    subtitle: 'Information about your account',
                    children: [
                      _buildNavigationTile(
                        icon: Icons.lock_outline,
                        title: 'Privacy information',
                        subtitle: 'How your information is handled',
                        onTap: () => _showInformation(
                          'Privacy information',
                          'ElderCare Connect is designed to help '
                              'families and caregivers coordinate '
                              'elderly care. Account information and '
                              'care records will be managed through '
                              'the app security system.',
                        ),
                      ),
                      _buildNavigationTile(
                        icon: Icons.security_outlined,
                        title: 'Account security',
                        subtitle: 'Keep your account protected',
                        onTap: () => _showInformation(
                          'Account security',
                          'Use a strong password and never share '
                              'your login credentials. Account '
                              'security features will be connected '
                              'during backend integration.',
                        ),
                        showDivider: false,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _buildSection(
                    title: 'Support',
                    subtitle: 'Get help using ElderCare Connect',
                    children: [
                      _buildNavigationTile(
                        icon: Icons.help_outline,
                        title: 'Help and support',
                        subtitle: 'Frequently asked questions and assistance',
                        onTap: () => _showInformation(
                          'Help and support',
                          'Help and support navigation will be '
                              'connected when the application '
                              'navigation is finalized.',
                        ),
                      ),
                      _buildNavigationTile(
                        icon: Icons.info_outline,
                        title: 'About ElderCare Connect',
                        subtitle: 'Learn more about the application',
                        onTap: () => _showInformation(
                          'About ElderCare Connect',
                          'ElderCare Connect supports elderly '
                              'people through daily check-ins, '
                              'family connections, and caregiver '
                              'coordination.',
                        ),
                        showDivider: false,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: Column(
                      children: [
                        const Icon(
                          Icons.favorite_outline,
                          color: primaryColor,
                          size: 28,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'ElderCare Connect',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF263B38),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Version 1.0.0',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Designed with care for every generation.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIntroduction() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F4F1),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          Icon(Icons.tune_outlined, color: primaryColor, size: 34),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your preferences',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172B2A),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Adjust your experience and choose '
                  'how ElderCare Connect keeps you informed.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: Color(0xFF526663),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5EAEA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B2A),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              _iconContainer(icon),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF263B38),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Switch.adaptive(
                value: value,
                activeTrackColor: primaryColor,
                onChanged: onChanged,
              ),
            ],
          ),
        ),
        if (showDivider) const Divider(height: 1, color: Color(0xFFF0F2F2)),
      ],
    );
  }

  Widget _buildNavigationTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 3),
          leading: _iconContainer(icon),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF263B38),
            ),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          trailing: const Icon(Icons.chevron_right, color: Colors.grey),
          onTap: onTap,
        ),
        if (showDivider) const Divider(height: 1, color: Color(0xFFF0F2F2)),
      ],
    );
  }

  Widget _iconContainer(IconData icon) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: primaryColor.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Icon(icon, color: primaryColor, size: 21),
    );
  }
}
