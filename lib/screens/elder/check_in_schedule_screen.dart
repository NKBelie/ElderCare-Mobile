import 'package:flutter/material.dart';

class CheckInScheduleScreen extends StatefulWidget {
  const CheckInScheduleScreen({super.key});

  @override
  State<CheckInScheduleScreen> createState() => _CheckInScheduleScreenState();
}

class _CheckInScheduleScreenState extends State<CheckInScheduleScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  final List<Map<String, dynamic>> _schedules = [
    {
      'title': 'Morning check-in',
      'description': 'Let your family know you are awake and well.',
      'time': const TimeOfDay(hour: 8, minute: 0),
      'icon': Icons.wb_sunny_outlined,
      'enabled': true,
    },
    {
      'title': 'Afternoon check-in',
      'description': 'Share how you are feeling during the day.',
      'time': const TimeOfDay(hour: 13, minute: 0),
      'icon': Icons.wb_cloudy_outlined,
      'enabled': true,
    },
    {
      'title': 'Evening check-in',
      'description': 'Confirm that you are safe before the night.',
      'time': const TimeOfDay(hour: 19, minute: 0),
      'icon': Icons.nightlight_outlined,
      'enabled': true,
    },
  ];

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  Future<void> _selectTime(int index) async {
    final currentTime = _schedules[index]['time'] as TimeOfDay;

    final selectedTime = await showTimePicker(
      context: context,
      initialTime: currentTime,
      helpText: 'Select check-in time',
    );

    if (selectedTime != null && mounted) {
      setState(() {
        _schedules[index]['time'] = selectedTime;
      });
    }
  }

  void _toggleSchedule(int index, bool value) {
    setState(() {
      _schedules[index]['enabled'] = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final activeCount = _schedules
        .where((schedule) => schedule['enabled'] == true)
        .length;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'Check-in Schedule',
          style: TextStyle(
            color: Color(0xFF172B2A),
            fontWeight: FontWeight.bold,
            fontSize: 20,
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
                  _buildSummaryCard(activeCount),
                  const SizedBox(height: 26),
                  const Text(
                    'Your daily check-ins',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF172B2A),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ...List.generate(
                    _schedules.length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _buildScheduleCard(index),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildReminderInformation(),
                  const SizedBox(height: 24),
                  _buildHelpCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIntroduction() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Stay connected every day',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF172B2A),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Choose when you would like to check in with your family '
          'and let them know you are doing well.',
          style: TextStyle(
            fontSize: 16,
            height: 1.5,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(int activeCount) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            height: 54,
            width: 54,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.calendar_month_outlined,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Active check-ins',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  '$activeCount of ${_schedules.length} scheduled',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.check_circle_outline, color: Colors.white, size: 30),
        ],
      ),
    );
  }

  Widget _buildScheduleCard(int index) {
    final schedule = _schedules[index];
    final bool enabled = schedule['enabled'] as bool;
    final time = schedule['time'] as TimeOfDay;

    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: enabled ? const Color(0xFFDCEAE7) : const Color(0xFFE5EAEA),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: primaryColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  schedule['icon'] as IconData,
                  color: primaryColor,
                  size: 27,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      schedule['title'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF172B2A),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      schedule['description'] as String,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: enabled,
                activeThumbColor: primaryColor,
                onChanged: (value) => _toggleSchedule(index, value),
              ),
            ],
          ),
          const Divider(height: 28),
          Row(
            children: [
              const Icon(Icons.access_time, color: primaryColor, size: 22),
              const SizedBox(width: 10),
              Text(
                _formatTime(time),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF172B2A),
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () => _selectTime(index),
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: const Text('Change time'),
                style: TextButton.styleFrom(foregroundColor: primaryColor),
              ),
            ],
          ),
          if (!enabled)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'This check-in is currently turned off.',
                  style: TextStyle(color: Colors.orange.shade800, fontSize: 13),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildReminderInformation() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF5F2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.notifications_active_outlined,
            color: primaryColor,
            size: 25,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'You will be reminded when it is time to check in. '
              'If you miss a check-in, your family may be notified '
              'according to your care settings.',
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Color(0xFF315C55),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE5EAEA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Need help?',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B2A),
            ),
          ),
          const SizedBox(height: 7),
          Text(
            'Ask a family member or caregiver to help you '
            'adjust your check-in schedule.',
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
