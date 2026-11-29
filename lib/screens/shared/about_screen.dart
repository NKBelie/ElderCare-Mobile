import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
          'About ElderCare Connect',
          style: TextStyle(
            color: Color(0xFF172B2A),
            fontWeight: FontWeight.bold,
            fontSize: 20,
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
                  _buildAppHeader(),
                  const SizedBox(height: 22),
                  _buildInformationCard(),
                  const SizedBox(height: 18),
                  _buildMissionCard(),
                  const SizedBox(height: 18),
                  _buildFeaturesCard(),
                  const SizedBox(height: 18),
                  _buildVersionCard(),
                  const SizedBox(height: 24),
                  const Center(
                    child: Text(
                      'Designed with care for a connected community.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF71817E), fontSize: 13),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5EAEA)),
      ),
      child: Column(
        children: [
          Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
              color: const Color(0xFFE5F5EF),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.volunteer_activism_outlined,
              color: primaryColor,
              size: 52,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'ElderCare Connect',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B2A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Supporting independent and connected living.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInformationCard() {
    return _sectionCard(
      title: 'About the application',
      child: const Text(
        'ElderCare Connect is a mobile application concept designed to '
        'help older adults stay connected with their families and caregivers. '
        'It provides tools for daily check-ins, care coordination, '
        'notifications and emergency contact management.',
        style: TextStyle(fontSize: 14, height: 1.7, color: Color(0xFF53635F)),
      ),
    );
  }

  Widget _buildMissionCard() {
    return _sectionCard(
      title: 'Our mission',
      child: const Text(
        'To make elderly care more accessible, organized and connected '
        'by helping families, caregivers and older adults stay informed '
        'and involved in everyday care.',
        style: TextStyle(fontSize: 14, height: 1.7, color: Color(0xFF53635F)),
      ),
    );
  }

  Widget _buildFeaturesCard() {
    return _sectionCard(
      title: 'Key features',
      child: Column(
        children: [
          _featureRow(Icons.favorite_outline, 'Daily wellbeing check-ins'),
          _featureRow(Icons.people_outline, 'Family connections'),
          _featureRow(
            Icons.medical_services_outlined,
            'Caregiver coordination',
          ),
          _featureRow(
            Icons.notifications_active_outlined,
            'Care notifications',
          ),
          _featureRow(Icons.emergency_outlined, 'Emergency contacts'),
          _featureRow(Icons.accessibility_new, 'Accessibility preferences'),
        ],
      ),
    );
  }

  Widget _buildVersionCard() {
    return _sectionCard(
      title: 'Application information',
      child: Column(
        children: [
          _informationRow('Application', 'ElderCare Connect'),
          _informationRow('Platform', 'Flutter mobile application'),
          _informationRow('Version', '1.0.0'),
          _informationRow('Region', 'Rwanda'),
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
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _featureRow(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: primaryColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF263B38),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _informationRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF263B38),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
