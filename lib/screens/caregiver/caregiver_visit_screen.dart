import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF087F70);
const Color _backgroundColor = Color(0xFFF7F9FA);
const Color _textColor = Color(0xFF243238);
const Color _mutedColor = Color(0xFF718096);

class CaregiverVisitScreen extends StatefulWidget {
  const CaregiverVisitScreen({super.key});

  @override
  State<CaregiverVisitScreen> createState() => _CaregiverVisitScreenState();
}

class _CaregiverVisitScreenState extends State<CaregiverVisitScreen> {
  final TextEditingController _notesController = TextEditingController();

  final List<String> _elders = [
    'Margaret Uwimana',
    'Jeanette Mukamana',
    'Peter Niyonsenga',
  ];

  final List<_CareTask> _tasks = [
    _CareTask(title: 'Check general wellbeing'),
    _CareTask(title: 'Confirm medication was taken'),
    _CareTask(title: 'Check meals and hydration'),
    _CareTask(title: 'Ask about pain or discomfort'),
    _CareTask(title: 'Review the living environment'),
    _CareTask(title: 'Update family member'),
  ];

  String _selectedElder = 'Margaret Uwimana';
  String _visitOutcome = 'Completed successfully';
  bool _visitCompleted = false;

  int get _completedTasks => _tasks.where((task) => task.isCompleted).length;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _completeVisit() {
    if (_visitCompleted) return;

    if (_completedTasks == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete at least one visit task.'),
        ),
      );
      return;
    }

    setState(() => _visitCompleted = true);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Visit marked as completed in this demo.'),
        backgroundColor: _primaryColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Record Visit',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.white,
        foregroundColor: _textColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildElderSelector(),
            const SizedBox(height: 16),
            _buildVisitInformation(),
            const SizedBox(height: 16),
            _buildTaskChecklist(),
            const SizedBox(height: 16),
            _buildOutcomeSelector(),
            const SizedBox(height: 16),
            _buildNotesSection(),
            const SizedBox(height: 24),
            _buildSubmitButton(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.assignment_turned_in_outlined,
            color: Colors.white,
            size: 30,
          ),
          SizedBox(height: 12),
          Text(
            'Visit checklist',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Record the care provided and update the visit outcome.',
            style: TextStyle(color: Colors.white70, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildElderSelector() {
    return _sectionCard(
      title: 'Select elder',
      child: DropdownButtonFormField<String>(
        initialValue: _selectedElder,
        isExpanded: true,
        decoration: _inputDecoration('Choose an elder'),
        items: _elders
            .map((elder) => DropdownMenuItem(value: elder, child: Text(elder)))
            .toList(),
        onChanged: _visitCompleted
            ? null
            : (value) {
                if (value != null) {
                  setState(() => _selectedElder = value);
                }
              },
      ),
    );
  }

  Widget _buildVisitInformation() {
    return _sectionCard(
      title: 'Visit information',
      child: Column(
        children: [
          _informationRow(Icons.calendar_today_outlined, 'Date', 'Today'),
          const Divider(height: 22),
          _informationRow(Icons.access_time, 'Scheduled time', '10:00 AM'),
          const Divider(height: 22),
          _informationRow(
            Icons.location_on_outlined,
            'Visit location',
            'Elder’s home',
          ),
        ],
      ),
    );
  }

  Widget _buildTaskChecklist() {
    return _sectionCard(
      title: 'Care checklist',
      subtitle: 'Mark each activity after completing it.',
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: _tasks.isEmpty ? 0 : _completedTasks / _tasks.length,
                    minHeight: 8,
                    backgroundColor: const Color(0xFFE6ECEB),
                    color: _primaryColor,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '$_completedTasks/${_tasks.length}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: _primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._tasks.map(
            (task) => CheckboxListTile(
              value: task.isCompleted,
              onChanged: _visitCompleted
                  ? null
                  : (value) {
                      setState(() => task.isCompleted = value ?? false);
                    },
              activeColor: _primaryColor,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                task.title,
                style: const TextStyle(fontSize: 14, color: _textColor),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOutcomeSelector() {
    const outcomes = [
      'Completed successfully',
      'Elder was unavailable',
      'Visit partially completed',
      'Visit could not be completed',
    ];

    return _sectionCard(
      title: 'Visit outcome',
      child: RadioGroup<String>(
        groupValue: _visitOutcome,
        onChanged: (String? value) {
          if (!_visitCompleted && value != null) {
            setState(() => _visitOutcome = value);
          }
        },
        child: Column(
          children: outcomes
              .map(
                (outcome) => RadioListTile<String>(
                  value: outcome,
                  activeColor: _primaryColor,
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    outcome,
                    style: const TextStyle(fontSize: 14, color: _textColor),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _buildNotesSection() {
    return _sectionCard(
      title: 'Visit notes',
      subtitle: 'Add observations or important information.',
      child: TextField(
        controller: _notesController,
        enabled: !_visitCompleted,
        maxLines: 4,
        decoration: _inputDecoration('Write your visit notes here...')
            .copyWith(alignLabelWithHint: true),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      height: 54,
      child: ElevatedButton.icon(
        onPressed: _visitCompleted ? null : _completeVisit,
        icon: Icon(_visitCompleted ? Icons.check_circle : Icons.check),
        label: Text(
          _visitCompleted ? 'Visit recorded' : 'Complete visit',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryColor,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFFB7D8D2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    String? subtitle,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: _textColor,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 13, color: _mutedColor),
            ),
          ],
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _informationRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: _primaryColor, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: _mutedColor, fontSize: 14),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: _textColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFF8FAFA),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE1E8E7)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE1E8E7)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primaryColor, width: 1.5),
      ),
    );
  }
}

class _CareTask {
  _CareTask({required this.title}) : isCompleted = false;

  final String title;
  bool isCompleted;
}
