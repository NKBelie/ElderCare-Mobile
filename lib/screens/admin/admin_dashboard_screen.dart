import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'caregiver_approvals_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8F5),
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => FirebaseAuth.instance.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'System Administration',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            const Text('Manage verified caregiver applications.'),
            const SizedBox(height: 24),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.verified_user,
                  color: Color(0xFF087F70),
                ),
                title: const Text('Caregiver Approvals'),
                subtitle: const Text('Review pending caregiver accounts'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CaregiverApprovalsScreen(),
                    ),
                  );
                },
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.assignment_ind),
                title: Text('Caregiver Assignments'),
                subtitle: Text('Coming in Step 12.2'),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.analytics),
                title: Text('System Overview'),
                subtitle: Text('Coming later'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
