import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF087F70);
const Color _backgroundColor = Color(0xFFF7F9FA);
const Color _textColor = Color(0xFF243238);
const Color _mutedColor = Color(0xFF718096);

class CheckInScheduleSetupScreen extends StatefulWidget {
  const CheckInScheduleSetupScreen({super.key, this.onCompleted});

  final VoidCallback? onCompleted;

  @override
  State<CheckInScheduleSetupScreen> createState() =>
      _CheckInScheduleSetupScreenState();
}

class _CheckInScheduleSetupScreenState
    extends State<CheckInScheduleSetupScreen> {
  String _selectedFrequency = 'Every day';
  String _selectedTime = '08:00 AM';
  bool _enableReminder = true;
  bool _enableFamilyNotification = true;

  final List<String> _frequencies = [
    'Every day',
    'Weekdays',
    'Weekends',
    'Custom schedule',
  ];

  final Set<String> _selectedDays = {
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  };

  final List<String> _weekDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  Future<void> _selectTime() async {
    final initialTime = _parseTime(_selectedTime);

    final selected = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme
                .copyWith(primary: _primaryColor),
          ),
          child: child!,
        );
      },
    );

    if (selected == null || !mounted) return;

    setState(() {
      _selectedTime = _formatTime(selected);
    });
  }

  TimeOfDay _parseTime(String value) {
    final parts = value.split(' ');
    final timeParts = parts[0].split(':');

    var hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);

    if (parts.length > 1) {
      if (parts[1] == 'PM' && hour != 12) {
        hour += 12;
      } else if (parts[1] == 'AM' && hour == 12) {
        hour = 0;
      }
    }

    return TimeOfDay(hour: hour, minute: minute);
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';

    return '$hour:$minute $period';
  }

  void _toggleDay(String day) {
    setState(() {
      if (_selectedDays.contains(day)) {
        if (_selectedDays.length > 1) {
          _selectedDays.remove(day);
        }
      } else {
        _selectedDays.add(day);
      }
    });
  }

  void _saveSchedule() {
    if (_selectedFrequency == 'Custom schedule' && _selectedDays.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one day.')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Schedule saved in this demo: $_selectedFrequency at $_selectedTime.',
        ),
        backgroundColor: _primaryColor,
      ),
    );

    widget.onCompleted?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Check-in Schedule',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.white,
        foregroundColor: _textColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildIntroduction(),
            const SizedBox(height: 20),
            _buildFrequencyCard(),
            if (_selectedFrequency == 'Custom schedule') ...[
              const SizedBox(height: 16),
              _buildCustomDaysCard(),
            ],
            const SizedBox(height: 16),
            _buildTimeCard(),
            const SizedBox(height: 16),
            _buildReminderCard(),
            const SizedBox(height: 16),
            _buildFamilyNotificationCard(),
            const SizedBox(height: 22),
            _buildSaveButton(),
            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildIntroduction() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.schedule_outlined, color: Colors.white, size: 31),
          SizedBox(height: 12),
          Text(
            'Set your daily check-in',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 7),
          Text(
            'Choose when you would like to receive a reminder to '
            'let your family know you are doing well.',
            style: TextStyle(color: Colors.white70, height: 1.5, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildFrequencyCard() {
    return _sectionCard(
      title: 'How often should you check in?',
      subtitle: 'Choose how frequently you want to check in.',
      child: RadioGroup<String>(
        groupValue: _selectedFrequency,
        onChanged: (value) {
          if (value != null) {
            setState(() => _selectedFrequency = value);
          }
        },
        child: Column(
          children: _frequencies
              .map(
                (frequency) => RadioListTile<String>(
                  value: frequency,
                  activeColor: _primaryColor,
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    frequency,
                    style: const TextStyle(color: _textColor, fontSize: 14),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _buildCustomDaysCard() {
    return _sectionCard(
      title: 'Choose your days',
      subtitle: 'Select the days when you want to check in.',
      child: Wrap(
        spacing: 8,
        runSpacing: 9,
        children: _weekDays.map((day) {
          final selected = _selectedDays.contains(day);

          return FilterChip(
            label: Text(day.substring(0, 3)),
            selected: selected,
            onSelected: (_) => _toggleDay(day),
            showCheckmark: false,
            backgroundColor: const Color(0xFFF7F9FA),
            selectedColor: _primaryColor.withValues(alpha: 0.12),
            side: BorderSide(
              color: selected ? _primaryColor : const Color(0xFFE1E8E7),
            ),
            labelStyle: TextStyle(
              color: selected ? _primaryColor : _mutedColor,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTimeCard() {
    return _sectionCard(
      title: 'Preferred check-in time',
      subtitle: 'Choose a time that is convenient for you.',
      child: InkWell(
        onTap: _selectTime,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFA),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE1E8E7)),
          ),
          child: Row(
            children: [
              const Icon(Icons.access_time, color: _primaryColor, size: 23),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _selectedTime,
                  style: const TextStyle(
                    color: _textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Text(
                'Change',
                style: TextStyle(
                  color: _primaryColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              const SizedBox(width: 5),
              const Icon(Icons.chevron_right, color: _mutedColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReminderCard() {
    return _sectionCard(
      title: 'Check-in reminder',
      subtitle: 'Receive a reminder at your selected time.',
      child: SwitchListTile(
        value: _enableReminder,
        onChanged: (value) {
          setState(() => _enableReminder = value);
        },
        contentPadding: EdgeInsets.zero,
        activeThumbColor: _primaryColor,
        title: const Text(
          'Enable reminder',
          style: TextStyle(
            color: _textColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        subtitle: const Text(
          'Remind me when it is time to check in.',
          style: TextStyle(color: _mutedColor, fontSize: 12),
        ),
      ),
    );
  }

  Widget _buildFamilyNotificationCard() {
    return _sectionCard(
      title: 'Family notifications',
      subtitle: 'Choose whether your family should be informed.',
      child: SwitchListTile(
        value: _enableFamilyNotification,
        onChanged: (value) {
          setState(() => _enableFamilyNotification = value);
        },
        contentPadding: EdgeInsets.zero,
        activeThumbColor: _primaryColor,
        title: const Text(
          'Notify my family',
          style: TextStyle(
            color: _textColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        subtitle: const Text(
          'Allow connected family members to receive check-in updates.',
          style: TextStyle(color: _mutedColor, fontSize: 12),
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      height: 54,
      child: ElevatedButton.icon(
        onPressed: _saveSchedule,
        icon: const Icon(Icons.save_outlined),
        label: const Text(
          'Save check-in schedule',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    String? subtitle,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: _textColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                color: _mutedColor,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ],
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
