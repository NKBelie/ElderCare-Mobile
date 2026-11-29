import 'package:flutter/material.dart';

class ElderCheckInHistoryScreen extends StatefulWidget {
  const ElderCheckInHistoryScreen({super.key});

  @override
  State<ElderCheckInHistoryScreen> createState() =>
      _ElderCheckInHistoryScreenState();
}

class _ElderCheckInHistoryScreenState extends State<ElderCheckInHistoryScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  String selectedFilter = 'All';

  final List<_CheckInRecord> records = [
    _CheckInRecord(
      date: DateTime(2026, 11, 28),
      time: '8:00 AM',
      status: 'Completed',
      note: 'I am feeling good today.',
    ),
    _CheckInRecord(
      date: DateTime(2026, 11, 28),
      time: '1:00 PM',
      status: 'Completed',
      note: 'Everything is fine.',
    ),
    _CheckInRecord(
      date: DateTime(2026, 11, 28),
      time: '7:00 PM',
      status: 'Missed',
      note: '',
    ),
    _CheckInRecord(
      date: DateTime(2026, 11, 27),
      time: '8:00 AM',
      status: 'Completed',
      note: 'I slept well.',
    ),
    _CheckInRecord(
      date: DateTime(2026, 11, 27),
      time: '1:00 PM',
      status: 'Missed',
      note: '',
    ),
    _CheckInRecord(
      date: DateTime(2026, 11, 27),
      time: '7:00 PM',
      status: 'Completed',
      note: 'Had dinner and feeling comfortable.',
    ),
    _CheckInRecord(
      date: DateTime(2026, 11, 26),
      time: '8:00 AM',
      status: 'Completed',
      note: 'Good morning.',
    ),
    _CheckInRecord(
      date: DateTime(2026, 11, 26),
      time: '1:00 PM',
      status: 'Completed',
      note: 'Feeling well.',
    ),
    _CheckInRecord(
      date: DateTime(2026, 11, 26),
      time: '7:00 PM',
      status: 'Completed',
      note: 'I am fine.',
    ),
  ];

  List<_CheckInRecord> get filteredRecords {
    if (selectedFilter == 'All') {
      return records;
    }

    return records.where((record) => record.status == selectedFilter).toList();
  }

  int get completedCount =>
      records.where((record) => record.status == 'Completed').length;

  int get missedCount =>
      records.where((record) => record.status == 'Missed').length;

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _dayLabel(DateTime date) {
    final today = DateTime(2026, 11, 28);
    final yesterday = today.subtract(const Duration(days: 1));

    if (date.year == today.year &&
        date.month == today.month &&
        date.day == today.day) {
      return 'Today';
    }

    if (date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day) {
      return 'Yesterday';
    }

    return _formatDate(date);
  }

  Map<String, List<_CheckInRecord>> get groupedRecords {
    final Map<String, List<_CheckInRecord>> groups = {};

    for (final record in filteredRecords) {
      final key = '${record.date.year}-${record.date.month}-${record.date.day}';

      groups.putIfAbsent(key, () => []);
      groups[key]!.add(record);
    }

    return groups;
  }

  void _showRecordDetails(_CheckInRecord record) {
    final isCompleted = record.status == 'Completed';

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Check-in details',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _detailRow(
                Icons.calendar_today_outlined,
                'Date',
                _formatDate(record.date),
              ),
              _detailRow(Icons.access_time, 'Scheduled time', record.time),
              _detailRow(
                isCompleted ? Icons.check_circle_outline : Icons.warning_amber,
                'Status',
                record.status,
                valueColor: isCompleted
                    ? const Color(0xFF087F70)
                    : const Color(0xFFD97706),
              ),
              if (record.note.isNotEmpty) ...[
                const SizedBox(height: 12),
                const Text(
                  'Elder’s message',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    record.note,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
              if (!isCompleted) ...[
                const SizedBox(height: 12),
                const Text(
                  'No check-in was recorded for this scheduled time.',
                  style: TextStyle(color: Color(0xFF6B7280), fontSize: 13),
                ),
              ],
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(
    IconData icon,
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF6B7280), fontSize: 14),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: valueColor ?? const Color(0xFF202B33),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required int count,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE8ECEF)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 12),
            Text(
              count.toString(),
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF202B33),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilter(String label) {
    final isSelected = selectedFilter == label;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) {
        setState(() {
          selectedFilter = label;
        });
      },
      selectedColor: primaryColor,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : const Color(0xFF4B5563),
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
      side: BorderSide(
        color: isSelected ? primaryColor : const Color(0xFFE5E7EB),
      ),
      showCheckmark: false,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
    );
  }

  Widget _buildRecordCard(_CheckInRecord record) {
    final isCompleted = record.status == 'Completed';
    final statusColor = isCompleted
        ? const Color(0xFF087F70)
        : const Color(0xFFD97706);

    return InkWell(
      onTap: () => _showRecordDetails(record),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE8ECEF)),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isCompleted ? Icons.check_circle : Icons.access_time,
                color: statusColor,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    record.time,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: Color(0xFF202B33),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isCompleted
                        ? (record.note.isNotEmpty
                              ? record.note
                              : 'Check-in completed')
                        : 'No check-in received',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    record.status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 7),
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF9CA3AF),
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final groups = groupedRecords;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202B33),
        elevation: 0,
        title: const Text(
          'Check-in History',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.history, color: Colors.white, size: 22),
                    SizedBox(width: 9),
                    Text(
                      'Daily check-in records',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  'Marie Uwimana',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 23,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Review completed and missed check-ins',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Overview',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF202B33),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildSummaryCard(
                title: 'Completed',
                count: completedCount,
                icon: Icons.check_circle_outline,
                color: primaryColor,
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                title: 'Missed',
                count: missedCount,
                icon: Icons.warning_amber_rounded,
                color: const Color(0xFFD97706),
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                title: 'Total',
                count: records.length,
                icon: Icons.calendar_month_outlined,
                color: const Color(0xFF4976B8),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Check-in records',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF202B33),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              _buildFilter('All'),
              _buildFilter('Completed'),
              _buildFilter('Missed'),
            ],
          ),
          const SizedBox(height: 18),
          if (filteredRecords.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 35),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE8ECEF)),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.event_busy_outlined,
                    size: 42,
                    color: Color(0xFF9CA3AF),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No records found',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'There are no check-ins matching this filter.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF6B7280), fontSize: 13),
                  ),
                ],
              ),
            )
          else
            ...groups.entries.map((entry) {
              final date = entry.value.first.date;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10, top: 4),
                    child: Text(
                      _dayLabel(date),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                  ),
                  ...entry.value.map(_buildRecordCard),
                  const SizedBox(height: 8),
                ],
              );
            }),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Sample history for UI demonstration',
              style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckInRecord {
  final DateTime date;
  final String time;
  final String status;
  final String note;

  const _CheckInRecord({
    required this.date,
    required this.time,
    required this.status,
    required this.note,
  });
}
