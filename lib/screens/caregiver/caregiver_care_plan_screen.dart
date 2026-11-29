import 'package:flutter/material.dart';

class CaregiverCarePlanScreen extends StatefulWidget {
  const CaregiverCarePlanScreen({super.key});

  @override
  State<CaregiverCarePlanScreen> createState() =>
      _CaregiverCarePlanScreenState();
}

class _CaregiverCarePlanScreenState extends State<CaregiverCarePlanScreen> {
  static const Color primary = Color(0xFF087F70);

  String selectedElder = 'Marie Uwimana';

  final List<_CareTask> tasks = [
    _CareTask(
      'Morning wellness check',
      'Check general wellbeing and comfort.',
      '8:00 AM',
      true,
    ),
    _CareTask(
      'Medication reminder',
      'Remind elder to follow the prescribed medication plan.',
      '9:00 AM',
      false,
    ),
    _CareTask(
      'Light physical activity',
      'Support a gentle walk or approved movement.',
      '10:30 AM',
      false,
    ),
    _CareTask(
      'Lunch and hydration',
      'Check meal intake and encourage water.',
      '12:30 PM',
      false,
    ),
    _CareTask(
      'Afternoon check-in',
      'Ask about comfort, mood, and any concerns.',
      '2:00 PM',
      false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final completed = tasks.where((task) => task.done).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      appBar: AppBar(
        title: const Text('Care Plan'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202B33),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          DropdownButtonFormField<String>(
            initialValue: selectedElder,
            decoration: _decoration(
              'Select assigned elder',
              Icons.person_outline,
            ),
            items: ['Marie Uwimana', 'Josephine Mukamana', 'Agnes Nyirabazungu']
                .map((name) {
                  return DropdownMenuItem(value: name, child: Text(name));
                })
                .toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => selectedElder = value);
              }
            },
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daily care progress',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '$completed of ${tasks.length} tasks completed',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: completed / tasks.length,
                    minHeight: 8,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation(Colors.white),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Care instructions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          _infoCard(
            Icons.favorite_outline,
            'General wellbeing',
            'Observe changes in comfort, mood, mobility, appetite, '
                'and daily activity. Record concerns and report them '
                'through the appropriate care process.',
          ),

          _infoCard(
            Icons.medication_outlined,
            'Medication safety',
            'Follow the elder’s documented medication instructions. '
                'Do not change doses or provide medical advice. '
                'Escalate questions to an authorized health professional.',
          ),

          _infoCard(
            Icons.water_drop_outlined,
            'Hydration and meals',
            'Encourage regular fluids and meals according to the '
                'elder’s documented care needs.',
          ),

          const SizedBox(height: 22),

          const Text(
            'Daily care tasks',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          ...tasks.map((task) {
            return Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(13),
                side: const BorderSide(color: Color(0xFFE8ECEF)),
              ),
              child: CheckboxListTile(
                value: task.done,
                activeColor: primary,
                onChanged: (value) {
                  setState(() {
                    task.done = value ?? false;
                  });
                },
                title: Text(
                  task.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text('${task.time}\n${task.description}'),
                isThreeLine: true,
                controlAffinity: ListTileControlAffinity.leading,
              ),
            );
          }),

          const SizedBox(height: 14),

          const Text(
            'Demonstration care plan. Follow approved care instructions '
            'in real situations.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF8A939B), fontSize: 11),
          ),
        ],
      ),
    );
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: primary),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  Widget _infoCard(IconData icon, String title, String body) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0xFFE8ECEF)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primary, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  body,
                  style: const TextStyle(
                    color: Color(0xFF66717A),
                    height: 1.4,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CareTask {
  final String title;
  final String description;
  final String time;
  bool done;

  _CareTask(this.title, this.description, this.time, this.done);
}
