import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/family_connection.dart';
import '../../repositories/family_connection_repository.dart';
import 'family_invitations_screen.dart';
import 'connected_elder_details_screen.dart';

class FamilyDashboardScreen extends StatefulWidget {
  const FamilyDashboardScreen({super.key});

  @override
  State<FamilyDashboardScreen> createState() => _FamilyDashboardScreenState();
}

class _FamilyDashboardScreenState extends State<FamilyDashboardScreen> {
  static const primary = Color(0xFF087F70);
  static const darkGreen = Color(0xFF174D42);
  static const background = Color(0xFFF3F8F5);

  final _repository = FamilyConnectionRepository();

  late final String _uid;
  late final Stream<List<FamilyConnection>> _connections;

  @override
  void initState() {
    super.initState();

    _uid = FirebaseAuth.instance.currentUser!.uid;
    _connections = _repository.watchByFamilyMemberId(_uid);
  }

  void _openInvitations() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FamilyInvitationsScreen()),
    );
  }

  void _openElder(FamilyConnection connection) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ConnectedElderDetailsScreen(connection: connection),
      ),
    );
  }

  Widget _connectionCard(FamilyConnection connection) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                CircleAvatar(
                  backgroundColor: Color(0xFFE0F2E8),
                  child: Icon(Icons.person, color: primary),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Connected Elder',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),
                ),
                Icon(Icons.verified, color: primary),
              ],
            ),
            const SizedBox(height: 14),
            Text('Relationship: ${connection.relationship.name}'),
            const SizedBox(height: 6),
            Text(
              'Account ID: ${connection.elderId}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            Text(
              connection.canViewCheckIns
                  ? 'Check-in access enabled'
                  : 'Check-in access not granted',
              style: const TextStyle(color: darkGreen),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                onPressed: () => _openElder(connection),
                style: FilledButton.styleFrom(backgroundColor: primary),
                icon: const Icon(Icons.arrow_forward),
                label: const Text('View Details'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        title: const Text(
          'ElderCare Connect',
          style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Invitations',
            icon: const Icon(Icons.mail_outline, color: primary),
            onPressed: _openInvitations,
          ),
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout, color: primary),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: StreamBuilder<List<FamilyConnection>>(
          stream: _connections,
          builder: (context, snapshot) {
            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text(
                  'Family Dashboard',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Stay connected with your loved ones.',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),

                OutlinedButton.icon(
                  onPressed: _openInvitations,
                  icon: const Icon(Icons.mail_outline),
                  label: const Text('View Invitations'),
                ),

                const SizedBox(height: 24),
                const Text(
                  'Connected Elders',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 16),

                if (snapshot.hasError)
                  const Text(
                    'Unable to load connections. '
                    'Check your connection and permissions.',
                  )
                else if (!snapshot.hasData)
                  const Center(child: CircularProgressIndicator())
                else ...[
                  if (snapshot.data!
                      .where((c) => c.status == ConnectionStatus.active)
                      .isEmpty)
                    const Card(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          'No active elder connections yet. '
                          'Open Invitations to get started.',
                        ),
                      ),
                    ),

                  ...snapshot.data!
                      .where((c) => c.status == ConnectionStatus.active)
                      .map(_connectionCard),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
