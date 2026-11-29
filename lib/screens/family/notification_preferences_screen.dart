import 'package:flutter/material.dart';

class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  State<NotificationPreferencesScreen> createState() =>
      _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState
    extends State<NotificationPreferencesScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  bool pushNotifications = true;
  bool emailNotifications = true;
  bool smsNotifications = false;

  bool checkInCompleted = true;
  bool missedCheckIns = true;
  bool emergencyAlerts = true;
  bool caregiverUpdates = true;
  bool dailySummary = false;
  bool scheduleReminders = true;

  String summaryTime = '8:00 AM';

  void _savePreferences() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Notification preferences saved locally.')),
    );
  }

  Widget _buildSectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF202B33),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferenceSwitch({
    required String title,
    required String description,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      activeThumbColor: primaryColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
      secondary: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: primaryColor.withValues(alpha: 0.09),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Icon(icon, color: primaryColor, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF202B33),
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          description,
          style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8ECEF)),
      ),
      child: child,
    );
  }

  Future<void> _chooseSummaryTime() async {
    final selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: summaryTime.startsWith('8') ? 8 : 18,
        minute: 0,
      ),
    );

    if (selectedTime == null) return;

    setState(() {
      summaryTime = selectedTime.format(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202B33),
        elevation: 0,
        title: const Text(
          'Notification Preferences',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.notifications_active_outlined,
                  color: Colors.white,
                  size: 30,
                ),
                SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Stay connected',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Choose how and when you receive updates about your loved ones.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionTitle(
            'Delivery channels',
            'Choose where you want to receive notifications.',
          ),
          _buildCard(
            child: Column(
              children: [
                _buildPreferenceSwitch(
                  title: 'Push notifications',
                  description: 'Receive alerts through the mobile application.',
                  icon: Icons.notifications_outlined,
                  value: pushNotifications,
                  onChanged: (value) =>
                      setState(() => pushNotifications = value),
                ),
                const Divider(height: 1, indent: 14, endIndent: 14),
                _buildPreferenceSwitch(
                  title: 'Email notifications',
                  description: 'Receive important updates by email.',
                  icon: Icons.email_outlined,
                  value: emailNotifications,
                  onChanged: (value) =>
                      setState(() => emailNotifications = value),
                ),
                const Divider(height: 1, indent: 14, endIndent: 14),
                _buildPreferenceSwitch(
                  title: 'SMS notifications',
                  description: 'Receive text messages on your phone.',
                  icon: Icons.sms_outlined,
                  value: smsNotifications,
                  onChanged: (value) =>
                      setState(() => smsNotifications = value),
                ),
              ],
            ),
          ),
          _buildSectionTitle(
            'Notification types',
            'Select the updates that matter to you.',
          ),
          _buildCard(
            child: Column(
              children: [
                _buildPreferenceSwitch(
                  title: 'Completed check-ins',
                  description: 'When your elder confirms they are fine.',
                  icon: Icons.check_circle_outline,
                  value: checkInCompleted,
                  onChanged: (value) =>
                      setState(() => checkInCompleted = value),
                ),
                const Divider(height: 1, indent: 14, endIndent: 14),
                _buildPreferenceSwitch(
                  title: 'Missed check-ins',
                  description: 'When a scheduled check-in is not completed.',
                  icon: Icons.warning_amber_rounded,
                  value: missedCheckIns,
                  onChanged: (value) => setState(() => missedCheckIns = value),
                ),
                const Divider(height: 1, indent: 14, endIndent: 14),
                _buildPreferenceSwitch(
                  title: 'Emergency alerts',
                  description: 'Urgent safety and emergency notifications.',
                  icon: Icons.emergency_outlined,
                  value: emergencyAlerts,
                  onChanged: (value) => setState(() => emergencyAlerts = value),
                ),
                const Divider(height: 1, indent: 14, endIndent: 14),
                _buildPreferenceSwitch(
                  title: 'Caregiver updates',
                  description: 'Updates from assigned caregivers.',
                  icon: Icons.medical_services_outlined,
                  value: caregiverUpdates,
                  onChanged: (value) =>
                      setState(() => caregiverUpdates = value),
                ),
                const Divider(height: 1, indent: 14, endIndent: 14),
                _buildPreferenceSwitch(
                  title: 'Daily summary',
                  description: 'A summary of your elder’s daily activity.',
                  icon: Icons.summarize_outlined,
                  value: dailySummary,
                  onChanged: (value) => setState(() => dailySummary = value),
                ),
                const Divider(height: 1, indent: 14, endIndent: 14),
                _buildPreferenceSwitch(
                  title: 'Schedule reminders',
                  description: 'Reminders about upcoming check-in times.',
                  icon: Icons.alarm_outlined,
                  value: scheduleReminders,
                  onChanged: (value) =>
                      setState(() => scheduleReminders = value),
                ),
              ],
            ),
          ),
          if (dailySummary) ...[
            _buildSectionTitle(
              'Daily summary schedule',
              'Choose when you prefer to receive the daily summary.',
            ),
            _buildCard(
              child: ListTile(
                leading: const Icon(Icons.access_time, color: primaryColor),
                title: const Text(
                  'Summary delivery time',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                subtitle: Text(summaryTime),
                trailing: const Icon(Icons.chevron_right),
                onTap: _chooseSummaryTime,
              ),
            ),
          ],
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _savePreferences,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Save preferences',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              'Preferences are stored locally during this UI phase.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
            ),
          ),
        ],
      ),
    );
  }
}
