import 'package:flutter/material.dart';

class FamilyNotificationsScreen extends StatefulWidget {
  const FamilyNotificationsScreen({super.key});

  @override
  State<FamilyNotificationsScreen> createState() =>
      _FamilyNotificationsScreenState();
}

class _FamilyNotificationsScreenState extends State<FamilyNotificationsScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  String selectedFilter = 'All';

  final List<_FamilyNotification> notifications = [
    _FamilyNotification(
      title: 'Check-in completed',
      message: 'Marie Uwimana completed her morning check-in.',
      time: 'Today, 8:05 AM',
      category: 'Check-ins',
      icon: Icons.check_circle_outline,
      color: const Color(0xFF087F70),
      isRead: false,
    ),
    _FamilyNotification(
      title: 'Missed check-in',
      message: 'Marie has not completed her scheduled evening check-in.',
      time: 'Today, 7:30 PM',
      category: 'Alerts',
      icon: Icons.warning_amber_rounded,
      color: const Color(0xFFD97706),
      isRead: false,
    ),
    _FamilyNotification(
      title: 'Caregiver update',
      message: 'Jeanette Uwimana shared an update about Marie.',
      time: 'Yesterday, 3:15 PM',
      category: 'Caregiver',
      icon: Icons.medical_services_outlined,
      color: const Color(0xFF4976B8),
      isRead: true,
    ),
    _FamilyNotification(
      title: 'Check-in completed',
      message: 'Marie completed her afternoon check-in.',
      time: 'Yesterday, 1:04 PM',
      category: 'Check-ins',
      icon: Icons.check_circle_outline,
      color: const Color(0xFF087F70),
      isRead: true,
    ),
    _FamilyNotification(
      title: 'Emergency contact updated',
      message: 'Your emergency contact information was updated.',
      time: 'Nov 26, 2026',
      category: 'General',
      icon: Icons.contact_phone_outlined,
      color: const Color(0xFF7C5CBF),
      isRead: true,
    ),
  ];

  List<_FamilyNotification> get filteredNotifications {
    if (selectedFilter == 'All') {
      return notifications;
    }

    return notifications
        .where((notification) => notification.category == selectedFilter)
        .toList();
  }

  int get unreadCount =>
      notifications.where((notification) => !notification.isRead).length;

  void _markAllAsRead() {
    setState(() {
      for (final notification in notifications) {
        notification.isRead = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All notifications marked as read.')),
    );
  }

  void _showNotificationDetails(_FamilyNotification notification) {
    setState(() {
      notification.isRead = true;
    });

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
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
              Icon(notification.icon, color: notification.color, size: 32),
              const SizedBox(height: 14),
              Text(
                notification.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                notification.message,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF59636E),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                notification.time,
                style: const TextStyle(fontSize: 12, color: Color(0xFF9CA3AF)),
              ),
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

  Widget _buildFilter(String filter) {
    final selected = selectedFilter == filter;

    return ChoiceChip(
      label: Text(filter),
      selected: selected,
      onSelected: (_) {
        setState(() {
          selectedFilter = filter;
        });
      },
      selectedColor: primaryColor,
      backgroundColor: Colors.white,
      showCheckmark: false,
      side: BorderSide(
        color: selected ? primaryColor : const Color(0xFFE5E7EB),
      ),
      labelStyle: TextStyle(
        color: selected ? Colors.white : const Color(0xFF4B5563),
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
    );
  }

  Widget _buildNotificationCard(_FamilyNotification notification) {
    return InkWell(
      onTap: () => _showNotificationDetails(notification),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: notification.isRead ? Colors.white : const Color(0xFFEFF8F6),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: notification.isRead
                ? const Color(0xFFE8ECEF)
                : const Color(0xFFCEE8E2),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: notification.color.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                notification.icon,
                color: notification.color,
                size: 22,
              ),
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
                          notification.title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF202B33),
                          ),
                        ),
                      ),
                      if (!notification.isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: primaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    notification.message,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    notification.time,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF9CA3AF),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202B33),
        elevation: 0,
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          if (unreadCount > 0)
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
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.notifications_active_outlined,
                  color: Colors.white,
                  size: 30,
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
                      const SizedBox(height: 4),
                      Text(
                        '$unreadCount unread notifications',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Recent notifications',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF202B33),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 7,
            children: [
              _buildFilter('All'),
              _buildFilter('Check-ins'),
              _buildFilter('Alerts'),
              _buildFilter('Caregiver'),
              _buildFilter('General'),
            ],
          ),
          const SizedBox(height: 18),
          if (filteredNotifications.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 45),
              child: Column(
                children: [
                  Icon(
                    Icons.notifications_none,
                    size: 48,
                    color: Color(0xFF9CA3AF),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No notifications found',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'You have no notifications in this category.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF6B7280), fontSize: 13),
                  ),
                ],
              ),
            )
          else
            ...filteredNotifications.map(_buildNotificationCard),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Sample notifications for UI demonstration',
              style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
            ),
          ),
        ],
      ),
    );
  }
}

class _FamilyNotification {
  final String title;
  final String message;
  final String time;
  final String category;
  final IconData icon;
  final Color color;
  bool isRead;

  _FamilyNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.category,
    required this.icon,
    required this.color,
    required this.isRead,
  });
}
