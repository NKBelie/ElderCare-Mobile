import 'package:flutter/material.dart';

import '../../models/family_connection.dart';
import '../../repositories/family_connection_repository.dart';

import 'package:firebase_auth/firebase_auth.dart';

class MyFamilyScreen extends StatefulWidget {
  const MyFamilyScreen({super.key});

  @override
  State<MyFamilyScreen> createState() => _MyFamilyScreenState();
}

class _MyFamilyScreenState extends State<MyFamilyScreen> {
  final _repository = FamilyConnectionRepository();
  final _uidController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  FamilyRelationship _relationship = FamilyRelationship.daughter;
  bool _canViewCheckIns = true;
  bool _receiveAlerts = true;
  int _escalationOrder = 1;
  bool _saving = false;

  @override
  void dispose() {
    _uidController.dispose();
    super.dispose();
  }

  Future<void> _invite() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);

    try {
      await _repository.inviteFamilyMember(
        familyMemberId: _uidController.text.trim(),
        relationship: _relationship,
        canViewCheckIns: _canViewCheckIns,
        receiveAlerts: _receiveAlerts,
        escalationOrder: _escalationOrder,
      );

      if (!mounted) return;
      _uidController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invitation sent successfully.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Unable to invite: $e')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _revoke(FamilyConnection connection) async {
    try {
      await _repository.revokeConnection(connection);

      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Access revoked.')));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Unable to revoke: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('My Family')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Invite a family member',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ask your family member to share their '
              'ElderCare Connect account ID.',
            ),
            const SizedBox(height: 20),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _uidController,
                    decoration: const InputDecoration(
                      labelText: 'Family member UID',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Account ID is required'
                        : null,
                  ),
                  const SizedBox(height: 16),

                  DropdownButtonFormField<FamilyRelationship>(
                    initialValue: _relationship,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Relationship',
                      border: OutlineInputBorder(),
                    ),
                    items: FamilyRelationship.values.map((r) {
                      return DropdownMenuItem(value: r, child: Text(r.name));
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _relationship = value);
                      }
                    },
                  ),
                  const SizedBox(height: 12),

                  SwitchListTile(
                    title: const Text('View my check-ins'),
                    value: _canViewCheckIns,
                    onChanged: (value) {
                      setState(() => _canViewCheckIns = value);
                    },
                  ),

                  SwitchListTile(
                    title: const Text('Receive missed alerts'),
                    subtitle: const Text(
                      'Notifications will be enabled '
                      'in a later development step.',
                    ),
                    value: _receiveAlerts,
                    onChanged: (value) {
                      setState(() => _receiveAlerts = value);
                    },
                  ),

                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: _escalationOrder,
                    decoration: const InputDecoration(
                      labelText: 'Alert priority',
                      border: OutlineInputBorder(),
                    ),
                    items: List.generate(5, (index) {
                      final priority = index + 1;

                      return DropdownMenuItem(
                        value: priority,
                        child: Text('Priority $priority'),
                      );
                    }),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _escalationOrder = value);
                      }
                    },
                  ),

                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      onPressed: _saving ? null : _invite,
                      child: Text(_saving ? 'Sending...' : 'Send Invitation'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
            const Text(
              'Family connections',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            StreamBuilder<List<FamilyConnection>>(
              stream: _repository.watchByElderId(uid),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Unable to load connections.'),
                  );
                }

                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final connections = snapshot.data!
                    .where((c) => c.status != ConnectionStatus.revoked)
                    .toList();

                if (connections.isEmpty) {
                  return const ListTile(title: Text('No connections yet'));
                }

                return Column(
                  children: connections.map((connection) {
                    return Card(
                      child: ListTile(
                        title: Text(
                          '${connection.relationship.name} '
                          '(${connection.status.name})',
                        ),
                        subtitle: Text(
                          'Account: '
                          '${connection.familyMemberId}',
                        ),
                        trailing: TextButton(
                          onPressed: () => _revoke(connection),
                          child: const Text('Revoke'),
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
