import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/family_connection.dart';

class ConnectedElderDetailsScreen extends StatelessWidget {
  final FamilyConnection connection;

  const ConnectedElderDetailsScreen({super.key, required this.connection});

  static const primary = Color(0xFF087F70);
  static const darkGreen = Color(0xFF174D42);
  static const background = Color(0xFFF3F8F5);

  String get _today {
    final now = DateTime.now().toUtc().add(const Duration(hours: 2));

    return '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null || uid != connection.familyMemberId) {
      return const Scaffold(body: Center(child: Text('Access denied.')));
    }

    // Re-read the connection to detect permission changes.
    final connectionStream = FirebaseFirestore.instance
        .collection('family_connections')
        .doc(connection.id)
        .snapshots();

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        title: const Text('Elder Details'),
      ),
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: connectionStream,
        builder: (context, connectionSnapshot) {
          if (connectionSnapshot.hasError) {
            return const Center(child: Text('Unable to verify access.'));
          }

          if (!connectionSnapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = connectionSnapshot.data!.data();

          final authorized =
              data != null &&
              data['status'] == 'active' &&
              data['familyMemberId'] == uid &&
              data['elderId'] == connection.elderId;

          if (!authorized) {
            return const Center(
              child: Text('This family connection is no longer active.'),
            );
          }

          final canView = data['canViewCheckIns'] == true;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Icon(Icons.favorite, size: 54, color: primary),
              const SizedBox(height: 16),
              const Text(
                'Connected Elder',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 12),
              SelectableText(connection.elderId, textAlign: TextAlign.center),
              const SizedBox(height: 26),

              if (!canView)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'This elder has not granted '
                      'check-in viewing permission.',
                    ),
                  ),
                )
              else
                _TodayCheckIn(elderId: connection.elderId, localDate: _today),
            ],
          );
        },
      ),
    );
  }
}

class _TodayCheckIn extends StatelessWidget {
  final String elderId;
  final String localDate;

  const _TodayCheckIn({required this.elderId, required this.localDate});

  @override
  Widget build(BuildContext context) {
    // Read a deterministic daily check-in document.
    // Security Rules must confirm the active connection.
    final documentId = '${elderId}_$localDate';

    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('check_ins')
          .doc(documentId)
          .snapshots(includeMetadataChanges: true),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('Check-in information is unavailable.'),
            ),
          );
        }

        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final record = snapshot.data!;
        final data = record.data();

        // Never report a cached or unconfirmed record
        // as a confirmed current check-in.
        if (record.metadata.isFromCache || record.metadata.hasPendingWrites) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('Waiting for confirmed check-in data.'),
            ),
          );
        }

        if (data == null) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.schedule, size: 44, color: Colors.orange),
                  SizedBox(height: 12),
                  Text(
                    'No check-in recorded today',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'This does not necessarily mean '
                    'that the check-in is overdue.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        final checkedAt = data['checkedInAt'];
        final timestamp = checkedAt is Timestamp
            ? checkedAt.toDate().toUtc().add(const Duration(hours: 2))
            : null;

        final time = timestamp == null
            ? 'Time unavailable'
            : '${timestamp.hour.toString().padLeft(2, '0')}:'
                  '${timestamp.minute.toString().padLeft(2, '0')}';

        return Card(
          color: const Color(0xFFE3F4EA),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(
                  Icons.check_circle,
                  color: Color(0xFF087F70),
                  size: 56,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Checked in today',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF174D42),
                  ),
                ),
                const SizedBox(height: 10),
                Text('Recorded at $time (Kigali time)'),
              ],
            ),
          ),
        );
      },
    );
  }
}
