import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';

class CaregiverApprovalsScreen extends StatefulWidget {
  const CaregiverApprovalsScreen({super.key});

  @override
  State<CaregiverApprovalsScreen> createState() =>
      _CaregiverApprovalsScreenState();
}

class _CaregiverApprovalsScreenState extends State<CaregiverApprovalsScreen> {
  String? _reviewing;

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _applications =
      FirebaseFirestore.instance
          .collection('caregiver_applications')
          .where('status', isEqualTo: 'pending')
          .snapshots();

  Future<void> _review(String uid, String decision) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            decision == 'approve'
                ? 'Approve caregiver?'
                : 'Reject application?',
          ),
          content: const Text(
            'Verify the applicant’s identity and '
            'qualifications before approval. '
            'Do you want to continue?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() => _reviewing = uid);

    try {
      final callable = FirebaseFunctions.instanceFor(region: 'europe-west1')
          .httpsCallable('reviewCaregiverApplication');

      await callable.call({'caregiverId': uid, 'decision': decision});

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            decision == 'approve'
                ? 'Application approved.'
                : 'Application rejected.',
          ),
        ),
      );
    } on FirebaseFunctionsException catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message ?? error.code)));
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Review failed: $error')));
    } finally {
      if (mounted) {
        setState(() => _reviewing = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Caregiver Approvals')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: _applications,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Unable to load applications. '
                'Check administrator permissions.',
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final documents = snapshot.data!.docs;

          if (documents.isEmpty) {
            return const Center(child: Text('No pending applications.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: documents.length,
            itemBuilder: (context, index) {
              final application = documents[index].data();

              final uid = documents[index].id;
              final busy = _reviewing != null;

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        application['fullName']?.toString() ??
                            'Unnamed applicant',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      SelectableText(
                        'Email: '
                        '${application['email'] ?? ''}',
                      ),
                      SelectableText(
                        'Phone: '
                        '${application['phoneNumber'] ?? ''}',
                      ),
                      SelectableText('UID: $uid'),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: busy
                                  ? null
                                  : () => _review(uid, 'reject'),
                              child: const Text('Reject'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              onPressed: busy
                                  ? null
                                  : () => _review(uid, 'approve'),
                              child: Text(
                                _reviewing == uid ? 'Working...' : 'Approve',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
