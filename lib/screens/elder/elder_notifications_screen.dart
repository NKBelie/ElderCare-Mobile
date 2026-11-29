import 'package:flutter/material.dart';

class ElderNotificationsScreen extends StatefulWidget {
  const ElderNotificationsScreen({super.key});

  @override
  State<ElderNotificationsScreen> createState() =>
      _ElderNotificationsScreenState();
}

class _ElderNotificationsScreenState extends State<ElderNotificationsScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  String _selectedFilter = 'All';

  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Morning check-in reminder',
      'message': 'It is time to let your family know you are doing well.',
      'time': '8:00 AM',
      'date': 'Today',
      'category': 'Reminder',
      'icon': Icons.wb_sunny_outlined,
      'color': Color(0xFFE59A32),
      'read': false,
    },
    {
      'title': 'Your daughter sent you a message',
      'message': 'Good morning! I hope you have a wonderful day.',
      'time': '7:30 AM',
      'date': 'Today',
      'category': 'Family',
      'icon': Icons.favorite_outline,
      'color': Color(0xFFD96C83),
      'read': false,
    },
    {
      'title': 'Caregiver visit scheduled',
      'message': 'Jeanette is scheduled to visit you tomorrow at 10:00 AM.',
      'time': 'Yesterday',
      'date': 'Yesterday',
      'category': 'Caregiver',
      'icon': Icons.calendar_month_outlined,
      'color': Color(0xFF5486C5),
      'read': true,
    },
    {
      'title': 'Afternoon check-in reminder',
      'message': 'Please complete your afternoon check-in.',
      'time': 'Yesterday',
      'date': 'Yesterday',
      'category': 'Reminder',
      'icon': Icons.notifications_active_outlined,
      'color': Color(0xFFE59A32),
      'read': true,
    },
    {
      'title': 'Family connection updated',
      'message': 'Your son has been added to your family contacts.',
      'time': '2 days ago',
      'date': 'Earlier',
      'category': 'Family',
      'icon': Icons.people_outline,
      'color': Color(0xFFD96C83),
      'read': true,
    },
    {
      'title': 'Your care plan was updated',
      'message': 'Your caregiver updated your daily assistance plan.',
      'time': '3 days ago',
      'date': 'Earlier',
      'category': 'Caregiver',
      'icon': Icons.health_and_safety_outlined,
      'color': Color(0xFF5486C5),
      'read': true,
    },
  ];

  final List<String> _filters = [
    'All',
    'Reminder',
    'Family',
    'Caregiver',
    'Safety',
  ];

  List<Map<String, dynamic>> get _filteredNotifications {
    if (_selectedFilter == 'All') {
      return _notifications;
    }

    return _notifications
        .where((notification) => notification['category'] == _selectedFilter)
        .toList();
  }

  int get _unreadCount {
    return _notifications
        .where((notification) => notification['read'] == false)
        .length;
  }

  void _markAsRead(int index) {
    final notification = _filteredNotifications[index];

    setState(() {
      notification['read'] = true;
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (final notification in _notifications) {
        notification['read'] = true;
      }
    });
  }

  void _openNotification(Map<String, dynamic> notification) {
    setState(() {
      notification['read'] = true;
    });

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          icon: Icon(
            notification['icon'] as IconData,
            color: notification['color'] as Color,
            size: 36,
          ),
          title: Text(
            notification['title'] as String,
            textAlign: TextAlign.center,
          ),
          content: Text(
            notification['message'] as String,
            textAlign: TextAlign.center,
            style: const TextStyle(height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close', style: TextStyle(color: primaryColor)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final notifications = _filteredNotifications;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Color(0xFF172B2A),
            fontWeight: FontWeight.bold,
            fontSize: 21,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: const Text(
                'Read all',
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildSummary(),
            _buildFilters(),
            Expanded(
              child: notifications.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                      itemCount: notifications.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildNotificationCard(
                            notifications[index],
                            index,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummary() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Container(
              height: 52,
              width: 52,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.notifications_active_outlined,
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your updates',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _unreadCount == 0
                        ? 'You are all caught up!'
                        : '$_unreadCount unread notifications',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 52,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 9),
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final selected = _selectedFilter == filter;

          return ChoiceChip(
            label: Text(filter),
            selected: selected,
            onSelected: (_) {
              setState(() {
                _selectedFilter = filter;
              });
            },
            selectedColor: primaryColor,
            backgroundColor: Colors.white,
            labelStyle: TextStyle(
              color: selected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
            side: BorderSide(
              color: selected ? primaryColor : const Color(0xFFE0E5E5),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notification, int index) {
    final bool isRead = notification['read'] as bool;
    final Color iconColor = notification['color'] as Color;

    return Material(
      color: isRead ? Colors.white : const Color(0xFFEAF5F2),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () => _openNotification(notification),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isRead ? const Color(0xFFE5EAEA) : const Color(0xFFC7E2DA),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  notification['icon'] as IconData,
                  color: iconColor,
                  size: 25,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            notification['title'] as String,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF172B2A),
                            ),
                          ),
                        ),
                        if (!isRead)
                          Container(
                            height: 9,
                            width: 9,
                            margin: const EdgeInsets.only(left: 8, top: 5),
                            decoration: const BoxDecoration(
                              color: primaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      notification['message'] as String,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.45,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.grey.shade500,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          notification['time'] as String,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const Spacer(),
                        if (!isRead)
                          TextButton(
                            onPressed: () => _markAsRead(index),
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 30),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              'Mark as read',
                              style: TextStyle(
                                fontSize: 12,
                                color: primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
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
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                color: primaryColor.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none,
                color: primaryColor,
                size: 48,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'No notifications here',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172B2A),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'There are no ${_selectedFilter.toLowerCase()} '
              'notifications to show.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
