import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';

import '../../models/family_connection.dart';
import '../../repositories/family_connection_repository.dart';

class FamilyInvitationsScreen extends StatefulWidget {
  const FamilyInvitationsScreen({super.key});

  @override
  State<FamilyInvitationsScreen> createState() =>
      _FamilyInvitationsScreenState();
}

class _FamilyInvitationsScreenState extends State<FamilyInvitationsScreen> {
  final _repository = FamilyConnectionRepository();
  String? _processingId;

  Future<void> _process(
    FamilyConnection connection, {
    required bool accept,
  }) async {
    setState(() => _processingId = connection.id);

    try {
      if (accept) {
        await _repository.acceptInvitation(connection);
      } else {
        await _repository.declineInvitation(connection);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            accept ? 'Invitation accepted.' : 'Invitation declined.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to update invitation: $e')),
      );
    } finally {
      if (mounted) setState(() => _processingId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('Family Invitations')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Your account ID',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Share this ID with the elder who wants '
              'to connect with you.',
            ),
            const SizedBox(height: 12),
            SelectableText(uid),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.copy),
              label: const Text('Copy Account ID'),
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: uid));

                if (!context.mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Account ID copied.')),
                );
              },
            ),
            const SizedBox(height: 32),
            const Text(
              'Pending invitations',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            StreamBuilder<List<FamilyConnection>>(
              stream: _repository.watchByFamilyMemberId(uid),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Text('Unable to load invitations.');
                }

                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final pending = snapshot.data!
                    .where((c) => c.status == ConnectionStatus.pending)
                    .toList();

                if (pending.isEmpty) {
                  return const Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('No pending invitations.'),
                    ),
                  );
                }

                return Column(
                  children: pending.map((connection) {
                    final processing = _processingId == connection.id;

                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Invitation from an elder',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SelectableText('Elder ID: ${connection.elderId}'),
                            Text(
                              'Relationship: '
                              '${connection.relationship.name}',
                            ),
                            Text(
                              'Can view check-ins: '
                              '${connection.canViewCheckIns ? "Yes" : "No"}',
                            ),
                            Text(
                              'Receive alerts: '
                              '${connection.receiveAlerts ? "Yes" : "No"}',
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: processing
                                        ? null
                                        : () => _process(
                                            connection,
                                            accept: false,
                                          ),
                                    child: const Text('Decline'),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: FilledButton(
                                    onPressed: processing
                                        ? null
                                        : () => _process(
                                            connection,
                                            accept: true,
                                          ),
                                    child: const Text('Accept'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
