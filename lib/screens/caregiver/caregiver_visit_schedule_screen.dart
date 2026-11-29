import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CaregiverVisitScheduleScreen extends StatefulWidget {
  const CaregiverVisitScheduleScreen({super.key});

  @override
  State<CaregiverVisitScheduleScreen> createState() =>
      _CaregiverVisitScheduleScreenState();
}

class _CaregiverVisitScheduleScreenState
    extends State<CaregiverVisitScheduleScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  final List<_ScheduledVisit> _visits = [];

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();

    _visits.addAll([
      _ScheduledVisit(
        elderName: 'Marie Uwimana',
        purpose: 'Daily wellness check',
        dateTime: DateTime(now.year, now.month, now.day + 1, 9, 0),
        location: 'Kigali, Rwanda',
      ),
      _ScheduledVisit(
        elderName: 'John Niyonsenga',
        purpose: 'Medication assistance',
        dateTime: DateTime(now.year, now.month, now.day + 1, 14, 30),
        location: 'Kigali, Rwanda',
      ),
      _ScheduledVisit(
        elderName: 'Alice Mukamana',
        purpose: 'General health check',
        dateTime: DateTime(now.year, now.month, now.day + 2, 10, 0),
        location: 'Kigali, Rwanda',
      ),
    ]);

    _sortVisits();
  }

  void _sortVisits() {
    _visits.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  Future<void> _showAddVisitDialog() async {
    final formKey = GlobalKey<FormState>();
    final elderController = TextEditingController();
    final purposeController = TextEditingController();
    final locationController = TextEditingController();

    DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
    TimeOfDay selectedTime = const TimeOfDay(hour: 9, minute: 0);

    final result = await showDialog<_ScheduledVisit>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text(
                'Schedule a Visit',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: elderController,
                        decoration: const InputDecoration(
                          labelText: 'Elder name',
                          prefixIcon: Icon(Icons.person_outline),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? 'Enter the elder name'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: purposeController,
                        decoration: const InputDecoration(
                          labelText: 'Visit purpose',
                          prefixIcon: Icon(Icons.assignment_outlined),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? 'Enter the visit purpose'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: locationController,
                        decoration: const InputDecoration(
                          labelText: 'Location',
                          prefixIcon: Icon(Icons.location_on_outlined),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? 'Enter the visit location'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      _SelectionTile(
                        icon: Icons.calendar_month_outlined,
                        title: 'Visit date',
                        value: DateFormat('EEE, d MMM yyyy')
                            .format(selectedDate),
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: selectedDate,
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              const Duration(days: 365),
                            ),
                          );

                          if (picked != null) {
                            setDialogState(() {
                              selectedDate = picked;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 10),
                      _SelectionTile(
                        icon: Icons.access_time,
                        title: 'Visit time',
                        value: selectedTime.format(context),
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: selectedTime,
                          );

                          if (picked != null) {
                            setDialogState(() {
                              selectedTime = picked;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;

                    final visitDateTime = DateTime(
                      selectedDate.year,
                      selectedDate.month,
                      selectedDate.day,
                      selectedTime.hour,
                      selectedTime.minute,
                    );

                    if (visitDateTime.isBefore(DateTime.now())) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Choose a future date and time.'),
                        ),
                      );
                      return;
                    }

                    Navigator.pop(
                      dialogContext,
                      _ScheduledVisit(
                        elderName: elderController.text.trim(),
                        purpose: purposeController.text.trim(),
                        location: locationController.text.trim(),
                        dateTime: visitDateTime,
                      ),
                    );
                  },
                  child: const Text('Save Visit'),
                ),
              ],
            );
          },
        );
      },
    );

    elderController.dispose();
    purposeController.dispose();
    locationController.dispose();

    if (result != null && mounted) {
      setState(() {
        _visits.add(result);
        _sortVisits();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Visit added to your schedule.')),
      );
    }
  }

  void _removeVisit(_ScheduledVisit visit) {
    setState(() {
      _visits.remove(visit);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Visit removed from schedule.')),
    );
  }

  String _dateLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final visitDay = DateTime(date.year, date.month, date.day);

    if (visitDay == today) return 'Today';
    if (visitDay == today.add(const Duration(days: 1))) return 'Tomorrow';

    return DateFormat('EEEE, d MMM').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final groupedVisits = <String, List<_ScheduledVisit>>{};

    for (final visit in _visits) {
      final label = _dateLabel(visit.dateTime);
      groupedVisits.putIfAbsent(label, () => []).add(visit);
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Visit Schedule',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF172B2A),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddVisitDialog,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Schedule Visit'),
      ),
      body: _visits.isEmpty
          ? _buildEmptyState()
          : ListView(
              padding: const EdgeInsets.all(18),
              children: [
                _buildSummaryCard(),
                const SizedBox(height: 24),
                const Text(
                  'Upcoming Visits',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172B2A),
                  ),
                ),
                const SizedBox(height: 14),
                ...groupedVisits.entries.map((entry) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10, top: 8),
                        child: Text(
                          entry.key,
                          style: const TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      ...entry.value.map(_buildVisitCard),
                    ],
                  );
                }),
                const SizedBox(height: 90),
              ],
            ),
    );
  }

  Widget _buildSummaryCard() {
    final today = DateTime.now();
    final todayCount = _visits.where((visit) {
      return visit.dateTime.year == today.year &&
          visit.dateTime.month == today.month &&
          visit.dateTime.day == today.day;
    }).length;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your care schedule',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                SizedBox(height: 7),
                Text(
                  'Stay organized.\\nMake every visit count.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    height: 1.3,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              Text(
                '${_visits.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Scheduled',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 10),
              Text(
                '$todayCount today',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVisitCard(_ScheduledVisit visit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE8EEEE)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 54,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5F2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  DateFormat('d').format(visit.dateTime),
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                Text(
                  DateFormat('MMM').format(visit.dateTime),
                  style: const TextStyle(fontSize: 12, color: primaryColor),
                ),
              ],
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  visit.elderName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172B2A),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  visit.purpose,
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 15,
                      color: primaryColor,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      DateFormat('h:mm a').format(visit.dateTime),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 15,
                      color: primaryColor,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        visit.location,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'remove') {
                _removeVisit(visit);
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'remove',
                child: Row(
                  children: [
                    Icon(Icons.delete_outline, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Remove visit'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.event_available_outlined,
              size: 70,
              color: primaryColor,
            ),
            const SizedBox(height: 18),
            const Text(
              'No visits scheduled',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Create a visit schedule to organize your care activities.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _showAddVisitDialog,
              icon: const Icon(Icons.add),
              label: const Text('Schedule a Visit'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScheduledVisit {
  final String elderName;
  final String purpose;
  final String location;
  final DateTime dateTime;

  const _ScheduledVisit({
    required this.elderName,
    required this.purpose,
    required this.location,
    required this.dateTime,
  });
}

class _SelectionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onTap;

  const _SelectionTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF087F70)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 3),
                  Text(
                    value,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
