import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();

    // Sample notification data
    final notifications = [
      _Notification(
        icon: Icons.celebration,
        iconColor: Colors.amber,
        title: "New Achievement",
        message: "You've reached 50 rounds played at Pebble Beach",
        time: now.subtract(const Duration(minutes: 5)),
        isRead: false,
      ),
      _Notification(
        icon: Icons.leaderboard,
        iconColor: Colors.blueAccent,
        title: "Weekly Ranking",
        message: "You moved up 3 spots to #24 in your club rankings",
        time: now.subtract(const Duration(hours: 2)),
        isRead: false,
      ),
      _Notification(
        icon: Icons.golf_course,
        iconColor: Colors.green,
        title: "Round Completed",
        message: "Your scorecard from Bethpage Black has been processed",
        time: now.subtract(const Duration(days: 1)),
        isRead: true,
      ),
      _Notification(
        icon: Icons.people,
        iconColor: Colors.purpleAccent,
        title: "New Connection",
        message: "Tiger Woods accepted your friend request",
        time: now.subtract(const Duration(days: 2)),
        isRead: true,
      ),
      _Notification(
        icon: Icons.local_offer,
        iconColor: Colors.redAccent,
        title: "Special Offer",
        message: "50% off golf balls at the pro shop this weekend",
        time: now.subtract(const Duration(days: 3)),
        isRead: true,
      ),
      _Notification(
        icon: Icons.calendar_today,
        iconColor: Colors.tealAccent,
        title: "Upcoming Tee Time",
        message: "Don't forget your 9:30 AM tee time at St. Andrews tomorrow",
        time: now.subtract(const Duration(days: 4)),
        isRead: true,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[850],
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: false,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.checklist),
            onPressed: () {
              // Mark all as read action
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 80), // Space for bottom nav
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: notifications.length,
          separatorBuilder: (context, index) => const Divider(height: 16, color: Colors.transparent),
          itemBuilder: (context, index) {
            final notification = notifications[index];
            return _NotificationCard(
              notification: notification,
              theme: theme,
            );
          },
        ),
      ),
    );
  }
}

class _Notification {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String message;
  final DateTime time;
  final bool isRead;

  _Notification({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.message,
    required this.time,
    required this.isRead,
  });
}

class _NotificationCard extends StatelessWidget {
  final _Notification notification;
  final ThemeData theme;

  const _NotificationCard({
    required this.notification,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final timeFormat = DateFormat('MMM d, h:mm a');
    final timeString = timeFormat.format(notification.time);

    return Card(
      color: notification.isRead ? Colors.grey[900] : Colors.blueGrey[900],
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Handle notification tap
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon with notification indicator
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: notification.iconColor.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      notification.icon,
                      size: 24,
                      color: notification.iconColor,
                    ),
                  ),
                  if (!notification.isRead)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.grey[900]!,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 16),
              // Notification content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          notification.title,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          timeString,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.message,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[300],
                      ),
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
}