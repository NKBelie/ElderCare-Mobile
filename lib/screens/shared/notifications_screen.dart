import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  String _selectedFilter = 'All';

  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Daily check-in reminder',
      'message': 'It is time to complete your daily wellbeing check-in.',
      'category': 'Check-in',
      'time': 'Today, 8:00 AM',
      'icon': Icons.favorite_outline,
      'color': const Color(0xFFE5F5EF),
      'iconColor': const Color(0xFF087F70),
      'isRead': false,
    },
    {
      'title': 'Family connection updated',
      'message': 'A family connection has been added to your care network.',
      'category': 'Family',
      'time': 'Today, 7:30 AM',
      'icon': Icons.people_outline,
      'color': const Color(0xFFEAF1FF),
      'iconColor': const Color(0xFF4269B2),
      'isRead': false,
    },
    {
      'title': 'Care visit scheduled',
      'message': 'A caregiver visit has been added to your care plan.',
      'category': 'Care',
      'time': 'Yesterday, 3:45 PM',
      'icon': Icons.medical_services_outlined,
      'color': const Color(0xFFFFF2E4),
      'iconColor': const Color(0xFFC47A25),
      'isRead': true,
    },
    {
      'title': 'Profile updated',
      'message': 'Your personal information was updated successfully.',
      'category': 'Account',
      'time': 'Yesterday, 10:20 AM',
      'icon': Icons.person_outline,
      'color': const Color(0xFFF0EAFE),
      'iconColor': const Color(0xFF7855B5),
      'isRead': true,
    },
    {
      'title': 'Check-in completed',
      'message': 'Your wellbeing check-in has been recorded.',
      'category': 'Check-in',
      'time': 'Monday, 8:15 AM',
      'icon': Icons.check_circle_outline,
      'color': const Color(0xFFE5F5EF),
      'iconColor': const Color(0xFF087F70),
      'isRead': true,
    },
  ];

  List<Map<String, dynamic>> get _filteredNotifications {
    if (_selectedFilter == 'Unread') {
      return _notifications
          .where((notification) => !notification['isRead'])
          .toList();
    }

    if (_selectedFilter == 'Read') {
      return _notifications
          .where((notification) => notification['isRead'])
          .toList();
    }

    return _notifications;
  }

  int get _unreadCount {
    return _notifications
        .where((notification) => !notification['isRead'])
        .length;
  }

  void _markAsRead(Map<String, dynamic> notification) {
    setState(() {
      notification['isRead'] = true;
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (final notification in _notifications) {
        notification['isRead'] = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read.'),
        backgroundColor: primaryColor,
      ),
    );
  }

  void _deleteNotification(Map<String, dynamic> notification) {
    setState(() {
      _notifications.remove(notification);
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Notification removed.')));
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
                'Mark all read',
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                _buildSummary(),
                _buildFilters(),
                Expanded(
                  child: notifications.isEmpty
                      ? _buildEmptyState()
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                          itemCount: notifications.length,
                          separatorBuilder: (_, index) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            return _buildNotificationCard(notifications[index]);
                          },
                        ),
                ),
              ],
            ),
          ),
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
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE5EAEA)),
        ),
        child: Row(
          children: [
            Container(
              height: 54,
              width: 54,
              decoration: BoxDecoration(
                color: const Color(0xFFE5F5EF),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(
                Icons.notifications_active_outlined,
                color: primaryColor,
                size: 29,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your updates',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF172B2A),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _unreadCount == 0
                        ? 'You are all caught up.'
                        : 'You have $_unreadCount unread notifications.',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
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
    final filters = ['All', 'Unread', 'Read'];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Row(
        children: filters.map((filter) {
          final isSelected = _selectedFilter == filter;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    _selectedFilter = filter;
                  });
                },
                style: OutlinedButton.styleFrom(
                  backgroundColor: isSelected ? primaryColor : Colors.white,
                  foregroundColor: isSelected ? Colors.white : Colors.black87,
                  side: BorderSide(
                    color: isSelected ? primaryColor : const Color(0xFFE0E7E5),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  filter,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notification) {
    final bool isRead = notification['isRead'] as bool;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isRead
              ? const Color(0xFFE5EAEA)
              : primaryColor.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: notification['color'] as Color,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              notification['icon'] as IconData,
              color: notification['iconColor'] as Color,
              size: 23,
            ),
          ),
          const SizedBox(width: 12),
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
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isRead
                              ? FontWeight.w600
                              : FontWeight.bold,
                          color: const Color(0xFF263B38),
                        ),
                      ),
                    ),
                    if (!isRead)
                      Container(
                        height: 9,
                        width: 9,
                        margin: const EdgeInsets.only(top: 5, left: 6),
                        decoration: const BoxDecoration(
                          color: primaryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  notification['message'] as String,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.45,
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 9),
                Row(
                  children: [
                    Text(
                      notification['time'] as String,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    const Spacer(),
                    PopupMenuButton<String>(
                      tooltip: 'Notification options',
                      padding: EdgeInsets.zero,
                      icon: Icon(Icons.more_horiz, color: Colors.grey.shade600),
                      onSelected: (value) {
                        if (value == 'read') {
                          _markAsRead(notification);
                        } else if (value == 'delete') {
                          _deleteNotification(notification);
                        }
                      },
                      itemBuilder: (context) => [
                        if (!isRead)
                          const PopupMenuItem(
                            value: 'read',
                            child: Text('Mark as read'),
                          ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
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
              height: 85,
              width: 85,
              decoration: const BoxDecoration(
                color: Color(0xFFE5F5EF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none,
                color: primaryColor,
                size: 43,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'No notifications found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172B2A),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'There are no notifications in this category.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
