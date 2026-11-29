import 'package:flutter/material.dart';

class CaregiverVisitHistoryScreen extends StatefulWidget {
  const CaregiverVisitHistoryScreen({super.key});

  @override
  State<CaregiverVisitHistoryScreen> createState() =>
      _CaregiverVisitHistoryScreenState();
}

class _CaregiverVisitHistoryScreenState
    extends State<CaregiverVisitHistoryScreen> {
  static const Color primary = Color(0xFF087F70);

  String filter = 'All';

  final List<_VisitRecord> visits = [
    _VisitRecord(
      'Marie Uwimana',
      'Nov 28, 2026',
      '9:00 AM',
      'Completed',
      'Routine wellbeing visit and hydration check.',
    ),
    _VisitRecord(
      'Josephine Mukamana',
      'Nov 27, 2026',
      '11:00 AM',
      'Completed',
      'Follow-up visit and family update.',
    ),
    _VisitRecord(
      'Agnes Nyirabazungu',
      'Nov 26, 2026',
      '2:00 PM',
      'Missed',
      'Visit was not completed. Follow-up required.',
    ),
    _VisitRecord(
      'Marie Uwimana',
      'Nov 25, 2026',
      '10:00 AM',
      'Completed',
      'Reviewed daily routine and care plan.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final shown = filter == 'All'
        ? visits
        : visits.where((visit) => visit.status == filter).toList();

    final completed = visits
        .where((visit) => visit.status == 'Completed')
        .length;

    final missed = visits.length - completed;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      appBar: AppBar(
        title: const Text('Visit History'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202B33),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              _summary('Total visits', visits.length, const Color(0xFF4976B8)),
              const SizedBox(width: 10),
              _summary('Completed', completed, primary),
              const SizedBox(width: 10),
              _summary('Missed', missed, const Color(0xFFD97706)),
            ],
          ),

          const SizedBox(height: 22),

          const Text(
            'Visit records',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Wrap(
            spacing: 8,
            children: ['All', 'Completed', 'Missed'].map((value) {
              return ChoiceChip(
                label: Text(value),
                selected: filter == value,
                showCheckmark: false,
                selectedColor: primary,
                labelStyle: TextStyle(
                  color: filter == value
                      ? Colors.white
                      : const Color(0xFF4B5563),
                ),
                onSelected: (_) {
                  setState(() {
                    filter = value;
                  });
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 14),

          if (shown.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(35),
                child: Text('No visits found.'),
              ),
            )
          else
            ...shown.map((visit) {
              final isCompleted = visit.status == 'Completed';

              return Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                  side: const BorderSide(color: Color(0xFFE8ECEF)),
                ),
                margin: const EdgeInsets.only(bottom: 11),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(13),
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE6F4F1),
                    child: Icon(Icons.home_outlined, color: primary),
                  ),
                  title: Text(
                    visit.elder,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: Text(
                    '${visit.date} • ${visit.time}\n${visit.note}',
                    style: const TextStyle(fontSize: 12, height: 1.5),
                  ),
                  isThreeLine: true,
                  trailing: Text(
                    visit.status,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isCompleted ? primary : const Color(0xFFD97706),
                    ),
                  ),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (dialogContext) {
                        return AlertDialog(
                          title: Text(visit.elder),
                          content: Text(
                            '${visit.date} at ${visit.time}\n\n'
                            '${visit.note}\n\n'
                            'Status: ${visit.status}',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);
                              },
                              child: const Text('Close'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              );
            }),

          const SizedBox(height: 12),

          const Text(
            'Sample visit history for UI demonstration.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF8A939B), fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _summary(String title, int value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: const Color(0xFFE8ECEF)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.event_note, color: color),
            const SizedBox(height: 9),
            Text(
              '$value',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280)),
            ),
          ],
        ),
      ),
    );
  }
}

class _VisitRecord {
  final String elder;
  final String date;
  final String time;
  final String status;
  final String note;

  _VisitRecord(this.elder, this.date, this.time, this.status, this.note);
}
