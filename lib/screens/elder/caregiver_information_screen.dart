import 'package:flutter/material.dart';

class CaregiverInformationScreen extends StatelessWidget {
  const CaregiverInformationScreen({super.key});

  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'My Caregiver',
          style: TextStyle(
            color: Color(0xFF172B2A),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileCard(),
                  const SizedBox(height: 20),
                  _buildContactSection(context),
                  const SizedBox(height: 20),
                  _buildCareDetails(),
                  const SizedBox(height: 20),
                  _buildConnectionInformation(),
                  const SizedBox(height: 20),
                  _buildSafetyCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5EAEA)),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              const CircleAvatar(
                radius: 52,
                backgroundColor: Color(0xFFE2F2EF),
                child: Icon(Icons.person, size: 60, color: primaryColor),
              ),
              Positioned(
                right: 2,
                bottom: 2,
                child: Container(
                  height: 22,
                  width: 22,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2EAA70),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Jeanette Uwimana',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B2A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Professional Caregiver',
            style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFE5F5EF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified, color: Color(0xFF21865B), size: 17),
                SizedBox(width: 6),
                Text(
                  'Connected caregiver',
                  style: TextStyle(
                    color: Color(0xFF21865B),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection(BuildContext context) {
    return _sectionCard(
      title: 'Contact information',
      child: Column(
        children: [
          _informationRow(
            Icons.phone_outlined,
            'Phone number',
            '+250 788 123 456',
          ),
          const Divider(height: 24),
          _informationRow(
            Icons.email_outlined,
            'Email address',
            'jeanette@example.com',
          ),
          const Divider(height: 24),
          _informationRow(
            Icons.location_on_outlined,
            'Location',
            'Kigali, Rwanda',
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _contactButton(
                  icon: Icons.call_outlined,
                  label: 'Call',
                  onPressed: () => _showMessage(
                    context,
                    'Calling will be available after integration.',
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _contactButton(
                  icon: Icons.message_outlined,
                  label: 'Message',
                  onPressed: () => _showMessage(
                    context,
                    'Messaging will be available after integration.',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCareDetails() {
    return _sectionCard(
      title: 'Care information',
      child: Column(
        children: [
          _informationRow(Icons.work_outline, 'Experience', '3 years'),
          const Divider(height: 24),
          _informationRow(
            Icons.calendar_month_outlined,
            'Care started',
            '15 October 2026',
          ),
          const Divider(height: 24),
          _informationRow(Icons.access_time, 'Availability', 'Monday – Friday'),
          const Divider(height: 24),
          _informationRow(
            Icons.health_and_safety_outlined,
            'Care support',
            'Daily assistance',
          ),
        ],
      ),
    );
  }

  Widget _buildConnectionInformation() {
    return _sectionCard(
      title: 'Connection details',
      child: Column(
        children: [
          _informationRow(Icons.link, 'Connection status', 'Active'),
          const Divider(height: 24),
          _informationRow(
            Icons.verified_user_outlined,
            'Approval status',
            'Approved by you',
          ),
          const Divider(height: 24),
          _informationRow(
            Icons.calendar_today_outlined,
            'Last updated',
            '28 November 2026',
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3E2B8)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.shield_outlined, color: Color(0xFF9A6A12), size: 26),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your safety and privacy',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF76500C),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'You control who can access your care information. '
                  'If you no longer want this caregiver connected, '
                  'contact your family member or administrator.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Color(0xFF76500C),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5EAEA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B2A),
            ),
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }

  Widget _informationRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: primaryColor, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF263B38),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _contactButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 50,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 19),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
