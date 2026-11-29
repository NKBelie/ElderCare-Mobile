import 'package:flutter/material.dart';

class CaregiverElderDetailsScreen extends StatefulWidget {
  const CaregiverElderDetailsScreen({super.key});

  @override
  State<CaregiverElderDetailsScreen> createState() =>
      _CaregiverElderDetailsScreenState();
}

class _CaregiverElderDetailsScreenState
    extends State<CaregiverElderDetailsScreen> {
  static const Color primary = Color(0xFF087F70);

  String selectedElder = 'Marie Uwimana';

  final Map<String, List<String>> elders = {
    'Marie Uwimana': [
      '72',
      'Kigali, Gasabo',
      '+250 788 123 456',
      'Daughter: Alice Uwimana',
      'Regular support',
    ],
    'Josephine Mukamana': [
      '68',
      'Kigali, Kicukiro',
      '+250 788 234 567',
      'Son: David Mukamana',
      'Needs check-in follow-up',
    ],
    'Agnes Nyirabazungu': [
      '81',
      'Kigali, Gasabo',
      '+250 788 456 789',
      'Daughter: Grace Nyirabazungu',
      'Regular support',
    ],
  };

  @override
  Widget build(BuildContext context) {
    final data = elders[selectedElder]!;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      appBar: AppBar(
        title: const Text('Elder Details'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202B33),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          DropdownButtonFormField<String>(
            initialValue: selectedElder,
            decoration: InputDecoration(
              labelText: 'Select elder',
              prefixIcon: const Icon(Icons.person_outline, color: primary),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            items: elders.keys.map((elder) {
              return DropdownMenuItem(value: elder, child: Text(elder));
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedElder = value;
                });
              }
            },
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 38,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.elderly, color: primary, size: 40),
                ),
                const SizedBox(height: 12),
                Text(
                  selectedElder,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 21,
                  ),
                ),
                Text(
                  '${data[0]} years old',
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                const Chip(
                  label: Text('Assigned to you'),
                  backgroundColor: Color(0xFFE6F4F1),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Personal information',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          _infoRow(Icons.location_on_outlined, 'Location', data[1]),

          _infoRow(Icons.phone_outlined, 'Phone number', data[2]),

          _infoRow(Icons.family_restroom, 'Emergency contact', data[3]),

          _infoRow(Icons.health_and_safety_outlined, 'Care status', data[4]),

          const SizedBox(height: 18),

          const Text(
            'Care overview',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          _overview(
            Icons.check_circle_outline,
            'Latest check-in',
            'Morning check-in recorded at 8:05 AM',
            primary,
          ),

          const SizedBox(height: 9),

          _overview(
            Icons.calendar_today_outlined,
            'Next scheduled visit',
            'Today at 10:00 AM',
            const Color(0xFF4976B8),
          ),

          const SizedBox(height: 9),

          _overview(
            Icons.assignment_outlined,
            'Care plan',
            'Review daily care tasks and documented instructions',
            const Color(0xFF7C5CBF),
          ),

          const SizedBox(height: 16),

          const Text(
            'This is sample information for UI demonstration. '
            'Verify identity and care details in the connected system.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF8A939B), fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8ECEF)),
      ),
      child: Row(
        children: [
          Icon(icon, color: primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _overview(
    IconData icon,
    String title,
    String description,
    Color color,
  ) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      tileColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
      ),
      subtitle: Text(description, style: const TextStyle(fontSize: 12)),
    );
  }
}
