import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF087F70);
const Color _backgroundColor = Color(0xFFF7F9FA);
const Color _textColor = Color(0xFF243238);
const Color _mutedColor = Color(0xFF718096);

class CaregiverAlertsScreen extends StatefulWidget {
  const CaregiverAlertsScreen({super.key});

  @override
  State<CaregiverAlertsScreen> createState() => _CaregiverAlertsScreenState();
}

class _CaregiverAlertsScreenState extends State<CaregiverAlertsScreen> {
  String _selectedFilter = 'All';

  final List<_CareAlert> _alerts = [
    _CareAlert(
      title: 'Missed daily check-in',
      message:
          'Margaret Uwimana has not submitted her expected daily check-in.',
      elderName: 'Margaret Uwimana',
      time: 'Today, 09:15 AM',
      type: 'Urgent',
      icon: Icons.warning_amber_rounded,
    ),
    _CareAlert(
      title: 'Visit reminder',
      message: 'You have a scheduled visit with Jeanette Mukamana.',
      elderName: 'Jeanette Mukamana',
      time: 'Today, 08:30 AM',
      type: 'Reminder',
      icon: Icons.calendar_today_outlined,
    ),
    _CareAlert(
      title: 'Family message',
      message: 'A family member added an update to the care information.',
      elderName: 'Peter Niyonsenga',
      time: 'Yesterday, 04:20 PM',
      type: 'Information',
      icon: Icons.family_restroom,
    ),
    _CareAlert(
      title: 'Care plan updated',
      message: 'The care plan has been updated for your assigned elder.',
      elderName: 'Agnes Uwamahoro',
      time: 'Yesterday, 11:10 AM',
      type: 'Information',
      icon: Icons.description_outlined,
    ),
    _CareAlert(
      title: 'Check-in received',
      message: 'The elder has submitted a daily wellbeing check-in.',
      elderName: 'Jeanette Mukamana',
      time: 'Monday, 09:00 AM',
      type: 'Reminder',
      icon: Icons.check_circle_outline,
    ),
  ];

  List<_CareAlert> get _filteredAlerts {
    if (_selectedFilter == 'All') return _alerts;

    return _alerts.where((alert) => alert.type == _selectedFilter).toList();
  }

  int get _unreadCount => _alerts.where((alert) => !alert.isRead).length;

  void _markAllAsRead() {
    setState(() {
      for (final alert in _alerts) {
        alert.isRead = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All alerts marked as read in this demo.')),
    );
  }

  void _markAsRead(_CareAlert alert) {
    setState(() => alert.isRead = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Alerts',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.white,
        foregroundColor: _textColor,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: _unreadCount == 0 ? null : _markAllAsRead,
            child: const Text(
              'Read all',
              style: TextStyle(
                color: _primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildSummary(),
            _buildFilters(),
            Expanded(
              child: _filteredAlerts.isEmpty
                  ? _buildEmptyState()
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                      itemCount: _filteredAlerts.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final alert = _filteredAlerts[index];
                        return _buildAlertCard(alert);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummary() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _primaryColor,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 25,
            backgroundColor: Colors.white24,
            child: Icon(
              Icons.notifications_active_outlined,
              color: Colors.white,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Stay informed',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  _unreadCount == 0
                      ? 'You are all caught up.'
                      : 'You have $_unreadCount unread alerts.',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          if (_unreadCount > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$_unreadCount new',
                style: const TextStyle(
                  color: _primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    const filters = ['All', 'Urgent', 'Reminder', 'Information'];

    return SizedBox(
      height: 54,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final selected = _selectedFilter == filter;

          return ChoiceChip(
            label: Text(filter),
            selected: selected,
            onSelected: (_) => setState(() => _selectedFilter = filter),
            selectedColor: _primaryColor,
            backgroundColor: Colors.white,
            labelStyle: TextStyle(
              color: selected ? Colors.white : _mutedColor,
              fontWeight: FontWeight.w600,
            ),
            side: BorderSide(
              color: selected ? _primaryColor : const Color(0xFFE3E9E8),
            ),
            showCheckmark: false,
          );
        },
      ),
    );
  }

  Widget _buildAlertCard(_CareAlert alert) {
    final color = _typeColor(alert.type);

    return InkWell(
      onTap: () {
        _markAsRead(alert);
        _showAlertDetails(alert);
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: alert.isRead ? Colors.white : const Color(0xFFF0F8F6),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: alert.isRead
                ? const Color(0xFFE8EEEE)
                : _primaryColor.withValues(alpha: 0.25),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(alert.icon, color: color, size: 23),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          alert.title,
                          style: const TextStyle(
                            color: _textColor,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (!alert.isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: _primaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    alert.message,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _mutedColor,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Row(
                    children: [
                      _typeBadge(alert.type, color),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          alert.time,
                          style: const TextStyle(
                            color: _mutedColor,
                            fontSize: 10,
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _typeBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: const BoxDecoration(
                color: Color(0xFFEAF5F2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none,
                color: _primaryColor,
                size: 40,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'No alerts here',
              style: TextStyle(
                color: _textColor,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 7),
            const Text(
              'There are no alerts in this category right now.',
              textAlign: TextAlign.center,
              style: TextStyle(color: _mutedColor),
            ),
          ],
        ),
      ),
    );
  }

  void _showAlertDetails(_CareAlert alert) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (context) {
        final color = _typeColor(alert.type);

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 28),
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
                const SizedBox(height: 22),
                Row(
                  children: [
                    Icon(alert.icon, color: color, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        alert.title,
                        style: const TextStyle(
                          color: _textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  alert.message,
                  style: const TextStyle(color: _mutedColor, height: 1.5),
                ),
                const SizedBox(height: 18),
                _detailRow('Elder', alert.elderName),
                const SizedBox(height: 10),
                _detailRow('Time', alert.time),
                const SizedBox(height: 10),
                _detailRow('Category', alert.type),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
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

  Widget _detailRow(String label, String value) {
    return Row(
      children: [
        SizedBox(
          width: 85,
          child: Text(
            label,
            style: const TextStyle(color: _mutedColor, fontSize: 13),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: _textColor,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  Color _typeColor(String type) {
    switch (type) {
      case 'Urgent':
        return const Color(0xFFD94848);
      case 'Reminder':
        return const Color(0xFFB7791F);
      default:
        return _primaryColor;
    }
  }
}

class _CareAlert {
  _CareAlert({
    required this.title,
    required this.message,
    required this.elderName,
    required this.time,
    required this.type,
    required this.icon,
  }) : isRead = false;

  final String title;
  final String message;
  final String elderName;
  final String time;
  final String type;
  final IconData icon;
  bool isRead;
}
