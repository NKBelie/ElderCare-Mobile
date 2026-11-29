import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../repositories/check_in_repository.dart';

class CheckInHistoryScreen extends StatefulWidget {
  const CheckInHistoryScreen({super.key});

  @override
  State<CheckInHistoryScreen> createState() => _CheckInHistoryScreenState();
}

class _CheckInHistoryScreenState extends State<CheckInHistoryScreen> {
  final _repository = CheckInRepository();

  late final Stream<List<Map<String, dynamic>>> _history;

  @override
  void initState() {
    super.initState();

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw StateError('User must be signed in.');
    }

    _history = _repository.watchElderHistory(user.uid);
  }

  String _formatDate(String date) {
    final parsed = DateTime.tryParse(date);
    if (parsed == null) return date;

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${parsed.day} '
        '${months[parsed.month - 1]} '
        '${parsed.year}';
  }

  String _formatTime(dynamic value) {
    if (value is! Timestamp) {
      return 'Time unavailable';
    }

    final kigaliTime = value.toDate().toUtc().add(const Duration(hours: 2));

    final hour = kigaliTime.hour;
    final minute = kigaliTime.minute;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;

    return '$displayHour:'
        '${minute.toString().padLeft(2, '0')} '
        '$period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Check-in History')),
      body: SafeArea(
        child: StreamBuilder<List<Map<String, dynamic>>>(
          stream: _history,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'Unable to load check-in history. '
                    'Check your connection or permissions.',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            final history = snapshot.data ?? [];

            if (history.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.event_note, size: 70, color: Colors.grey),
                      SizedBox(height: 20),
                      Text(
                        'No check-ins recorded yet',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Your daily check-ins will '
                        'appear here.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            }

            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  'Your recent check-ins',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                const Text('Showing up to 30 recent records'),
                const SizedBox(height: 20),

                ...history.map((item) {
                  final pending = item['isPending'] == true;
                  final fromCache = item['fromCache'] == true;

                  final isConfirmed = !pending && !fromCache;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 26,
                          backgroundColor: isConfirmed
                              ? Colors.green.shade100
                              : Colors.orange.shade100,
                          child: Icon(
                            isConfirmed ? Icons.check_circle : Icons.schedule,
                            color: isConfirmed
                                ? Colors.green.shade800
                                : Colors.orange.shade800,
                          ),
                        ),
                        title: Text(
                          _formatDate(item['localDate'] as String),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 5),
                            Text(_formatTime(item['checkedInAt'])),
                            const SizedBox(height: 5),
                            Text(
                              isConfirmed
                                  ? 'Saved check-in'
                                  : 'Awaiting server confirmation',
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}
