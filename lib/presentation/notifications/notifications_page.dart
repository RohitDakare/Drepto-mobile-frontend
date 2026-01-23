import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../widgets/custom_app_bar.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Mock Data
    final notifications = [
      {
        'id': 1,
        'type': 'info',
        'title': 'Welcome to Drepto!',
        'message':
            'Your account has been successfully created. Complete your profile to get the most out of our services.',
        'time': 'Just now',
        'read': false,
      },
      {
        'id': 2,
        'type': 'success',
        'title': 'Profile Updated',
        'message': 'Your general information has been updated successfully.',
        'time': '2 hours ago',
        'read': true,
      },
      {
        'id': 3,
        'type': 'warning',
        'title': 'Complete your Health Profile',
        'message':
            'Please add your allergies and past surgeries to your health profile for better recommendations.',
        'time': '1 day ago',
        'read': true,
      },
      {
        'id': 4,
        'type': 'system',
        'title': 'System Maintenance',
        'message':
            'Scheduled maintenance is planned for this Sunday at 2:00 AM. Services might be interrupted for 30 minutes.',
        'time': '2 days ago',
        'read': true,
      }
    ];

    return Scaffold(
      appBar: CustomAppBar(title: 'Notifications'),
      body: notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off_outlined,
                      size: 60, color: theme.colorScheme.outline),
                  SizedBox(height: 2.h),
                  Text('No Notifications', style: theme.textTheme.titleMedium),
                  Text('You\'re all caught up!',
                      style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant)),
                ],
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(4.w),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];
                final type = notification['type'] as String;
                final isRead = notification['read'] as bool;

                Color color;
                IconData icon;

                switch (type) {
                  case 'info':
                    color = Colors.blue;
                    icon = Icons.info_outline;
                    break;
                  case 'success':
                    color = Colors.green;
                    icon = Icons.check_circle_outline;
                    break;
                  case 'warning':
                    color = Colors.amber;
                    icon = Icons.warning_amber_rounded;
                    break;
                  default:
                    color = Colors.grey;
                    icon = Icons.circle_notifications;
                }

                return Card(
                  elevation: 0,
                  color: isRead
                      ? theme.colorScheme.surface
                      : theme.colorScheme.primaryContainer
                          .withValues(alpha: 0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                        color:
                            theme.colorScheme.outline.withValues(alpha: 0.2)),
                  ),
                  margin: EdgeInsets.only(bottom: 2.h),
                  child: Padding(
                    padding: EdgeInsets.all(4.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(icon, color: color, size: 24),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      notification['title'] as String,
                                      style:
                                          theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: isRead
                                            ? FontWeight.normal
                                            : FontWeight.bold,
                                        color: isRead
                                            ? theme.colorScheme.onSurface
                                            : theme.colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                  if (!isRead)
                                    Container(
                                        width: 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                            color: theme.colorScheme.primary,
                                            shape: BoxShape.circle)),
                                ],
                              ),
                              SizedBox(height: 0.5.h),
                              Text(notification['message'] as String,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                      color:
                                          theme.colorScheme.onSurfaceVariant)),
                              SizedBox(height: 1.h),
                              Row(
                                children: [
                                  Icon(Icons.access_time,
                                      size: 12,
                                      color: theme.colorScheme.outline),
                                  SizedBox(width: 1.w),
                                  Text(notification['time'] as String,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                              color:
                                                  theme.colorScheme.outline)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
