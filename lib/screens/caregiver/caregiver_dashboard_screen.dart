import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CaregiverDashboardScreen extends StatelessWidget {
  const CaregiverDashboardScreen({super.key});

  static const primary = Color(0xFF087F70);
  static const background = Color(0xFFF3F8F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text('Caregiver Dashboard'),
        backgroundColor: background,
        actions: [
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Welcome, Caregiver!',
              style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Support the elders assigned to your care.'),
            const SizedBox(height: 24),

            _featureCard(
              icon: Icons.people,
              title: 'Assigned Elders',
              subtitle: 'View elders assigned to you',
            ),

            _featureCard(
              icon: Icons.calendar_today,
              title: 'Daily Visit Plan',
              subtitle: 'Organize your visits',
            ),

            _featureCard(
              icon: Icons.edit_note,
              title: 'Record Visit',
              subtitle: 'Document completed visits',
            ),

            _featureCard(
              icon: Icons.notifications_active,
              title: 'Care Alerts',
              subtitle: 'View authorized follow-up alerts',
            ),
          ],
        ),
      ),
    );
  }

  Widget _featureCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, color: primary, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$subtitle — Coming soon'),
      ),
    );
  }
}
