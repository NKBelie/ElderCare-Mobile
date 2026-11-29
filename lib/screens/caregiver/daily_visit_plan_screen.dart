import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF087F70);
const Color _backgroundColor = Color(0xFFF7F9FA);
const Color _textColor = Color(0xFF243238);
const Color _mutedColor = Color(0xFF718096);

class DailyVisitPlanScreen extends StatefulWidget {
  const DailyVisitPlanScreen({super.key});

  @override
  State<DailyVisitPlanScreen> createState() => _DailyVisitPlanScreenState();
}

class _DailyVisitPlanScreenState extends State<DailyVisitPlanScreen> {
  final List<_DailyVisit> _visits = [
    _DailyVisit(
      elderName: 'Margaret Uwimana',
      address: 'Kigali, Kicukiro',
      time: '09:00 AM',
      duration: '45 minutes',
      priority: 'High priority',
      tasks: [
        'Check wellbeing',
        'Review medication',
        'Check meals and hydration',
      ],
    ),
    _DailyVisit(
      elderName: 'Jeanette Mukamana',
      address: 'Kigali, Remera',
      time: '11:00 AM',
      duration: '30 minutes',
      priority: 'Normal',
      tasks: [
        'Check blood pressure',
        'Discuss daily activities',
        'Update family',
      ],
    ),
    _DailyVisit(
      elderName: 'Peter Niyonsenga',
      address: 'Kigali, Kimironko',
      time: '02:00 PM',
      duration: '60 minutes',
      priority: 'Normal',
      tasks: [
        'Check general wellbeing',
        'Review care plan',
        'Record observations',
      ],
    ),
    _DailyVisit(
      elderName: 'Agnes Uwamahoro',
      address: 'Kigali, Gisozi',
      time: '04:00 PM',
      duration: '30 minutes',
      priority: 'Follow-up',
      tasks: ['Confirm recovery progress', 'Check medication'],
    ),
  ];

  int get _completedVisits =>
      _visits.where((visit) => visit.isCompleted).length;

  int get _totalTasks =>
      _visits.fold(0, (sum, visit) => sum + visit.tasks.length);

  int get _completedTasks => _visits.fold(
    0,
    (sum, visit) => sum + visit.tasks.where((task) => task.isCompleted).length,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Daily Visit Plan',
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
            _buildDateHeader(),
            const SizedBox(height: 18),
            _buildProgressCard(),
            const SizedBox(height: 22),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Today’s visits',
                    style: TextStyle(
                      color: _textColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '${_visits.length} scheduled',
                  style: const TextStyle(color: _mutedColor, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ..._visits.asMap().entries.map(
              (entry) => _buildVisitCard(entry.key, entry.value),
            ),
            const SizedBox(height: 20),
            _buildTaskProgress(),
          ],
        ),
      ),
    );
  }

  Widget _buildDateHeader() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.white24,
            child: Icon(Icons.calendar_month, color: Colors.white, size: 27),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your care schedule',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Today · Your planned home visits',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard() {
    final progress = _visits.isEmpty ? 0.0 : _completedVisits / _visits.length;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily progress',
            style: TextStyle(
              color: _textColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$_completedVisits',
                style: const TextStyle(
                  color: _primaryColor,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Text(
                  ' / ${_visits.length} visits completed',
                  style: const TextStyle(color: _mutedColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 9,
              color: _primaryColor,
              backgroundColor: const Color(0xFFE8EFED),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '${(progress * 100).round()}% of today’s visits completed',
            style: const TextStyle(color: _mutedColor, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildVisitCard(int index, _DailyVisit visit) {
    final isCompleted = visit.isCompleted;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCompleted
              ? _primaryColor.withValues(alpha: 0.35)
              : const Color(0xFFE8EEEE),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _primaryColor.withValues(alpha: 0.09),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.person_outline,
                    color: _primaryColor,
                    size: 23,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        visit.elderName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _textColor,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        visit.address,
                        style: const TextStyle(
                          color: _mutedColor,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                _statusBadge(
                  isCompleted ? 'Completed' : visit.priority,
                  isCompleted,
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                _detail(Icons.access_time, visit.time),
                const SizedBox(width: 18),
                _detail(Icons.timelapse, visit.duration),
              ],
            ),
            const SizedBox(height: 14),
            const Divider(height: 1, color: Color(0xFFEDF0F0)),
            const SizedBox(height: 12),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Visit activities',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: _textColor,
                      fontSize: 13,
                    ),
                  ),
                ),
                Text(
                  '${visit.tasks.where((task) => task.isCompleted).length}/${visit.tasks.length}',
                  style: const TextStyle(
                    color: _primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ...visit.tasks.map(
              (task) => CheckboxListTile(
                value: task.isCompleted,
                onChanged: isCompleted
                    ? null
                    : (value) {
                        setState(() {
                          task.isCompleted = value ?? false;
                        });
                      },
                contentPadding: EdgeInsets.zero,
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: _primaryColor,
                visualDensity: VisualDensity.compact,
                title: Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 13,
                    color: task.isCompleted ? _mutedColor : _textColor,
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: isCompleted ? null : () => _showVisitDetails(index),
                icon: const Icon(Icons.open_in_new, size: 17),
                label: Text(
                  isCompleted ? 'Visit completed' : 'View visit details',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _primaryColor,
                  side: const BorderSide(color: _primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskProgress() {
    final progress = _totalTasks == 0 ? 0.0 : _completedTasks / _totalTasks;

    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF5F2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.task_alt, color: _primaryColor, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Activity checklist',
                  style: TextStyle(
                    color: _textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$_completedTasks of $_totalTasks activities completed',
                  style: const TextStyle(color: _mutedColor, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            '${(progress * 100).round()}%',
            style: const TextStyle(
              color: _primaryColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _detail(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: _primaryColor),
        const SizedBox(width: 5),
        Text(text, style: const TextStyle(color: _mutedColor, fontSize: 12)),
      ],
    );
  }

  Widget _statusBadge(String label, bool completed) {
    final color = completed ? _primaryColor : const Color(0xFFB7791F);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showVisitDetails(int index) {
    final visit = _visits[index];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCE3E2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  visit.elderName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _textColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${visit.time} · ${visit.address}',
                  style: const TextStyle(color: _mutedColor),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Visit checklist',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: _textColor,
                  ),
                ),
                const SizedBox(height: 8),
                ...visit.tasks.map(
                  (task) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      task.isCompleted
                          ? Icons.check_circle
                          : Icons.circle_outlined,
                      color: task.isCompleted ? _primaryColor : _mutedColor,
                    ),
                    title: Text(task.title),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DailyVisit {
  _DailyVisit({
    required this.elderName,
    required this.address,
    required this.time,
    required this.duration,
    required this.priority,
    required List<String> tasks,
  }) : isCompleted = false,
       tasks = tasks.map((title) => _DailyTask(title: title)).toList();

  final String elderName;
  final String address;
  final String time;
  final String duration;
  final String priority;
  final List<_DailyTask> tasks;
  bool isCompleted;
}

class _DailyTask {
  _DailyTask({required this.title}) : isCompleted = false;

  final String title;
  bool isCompleted;
}
