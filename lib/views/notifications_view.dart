import 'package:flutter/material.dart';
import 'package:padhai/models/app_notification.dart';
import 'package:padhai/viewmodels/notifications_viewmodel.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  final NotificationsViewModel _viewModel = NotificationsViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.loadData();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        final upcoming = _viewModel.upcomingEvents;
        final notifications = _viewModel.notifications;

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: colorScheme.primary),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              'Notifications & Reminders',
              style: TextStyle(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              if (_viewModel.unreadCount > 0)
                TextButton(
                  onPressed: _viewModel.markAllAsRead,
                  child: const Text('Mark all read'),
                ),
            ],
          ),
          body: _viewModel.isLoading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: _viewModel.loadData,
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      // Quick Reminder Test Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: colorScheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: colorScheme.secondary.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.notifications_active,
                              color: colorScheme.secondary,
                              size: 28,
                            ),
                            const SizedBox(width: 14),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Local Study Alerts',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Calendar events and Pomodoro sessions trigger alerts.',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () async {
                                await _viewModel.sendTestReminder();
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Reminder notification sent!',
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: const Text('Remind'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      Text(
                        'Upcoming Study Events',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (upcoming.isEmpty)
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              'No upcoming calendar events scheduled.',
                              style: TextStyle(
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.6,
                                ),
                              ),
                            ),
                          ),
                        )
                      else
                        ...upcoming.map(
                          (event) => Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: colorScheme.secondary
                                    .withValues(alpha: 0.2),
                                child: Icon(
                                  Icons.event,
                                  color: colorScheme.secondary,
                                ),
                              ),
                              title: Text(
                                event.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                '${event.eventDate.day}/${event.eventDate.month}/${event.eventDate.year} • ${event.description}',
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(height: 24),

                      Text(
                        'Activity & Alerts',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (notifications.isEmpty)
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              'No notifications yet.',
                              style: TextStyle(
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.6,
                                ),
                              ),
                            ),
                          ),
                        )
                      else
                        ...notifications.map(
                          (item) => _buildNotificationTile(
                            context,
                            item,
                            colorScheme,
                          ),
                        ),
                    ],
                  ),
                ),
        );
      },
    );
  }

  Widget _buildNotificationTile(
    BuildContext context,
    AppNotification item,
    ColorScheme colorScheme,
  ) {
    final icon = switch (item.type) {
      'pomodoro' => Icons.timer,
      'event' => Icons.calendar_today,
      _ => Icons.notifications,
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: item.isRead
          ? colorScheme.surface
          : colorScheme.secondary.withValues(alpha: 0.12),
      child: ListTile(
        leading: Icon(
          icon,
          color: item.isRead ? colorScheme.primary : colorScheme.secondary,
        ),
        title: Text(
          item.title,
          style: TextStyle(
            fontWeight: item.isRead ? FontWeight.w500 : FontWeight.bold,
          ),
        ),
        subtitle: Text(item.body),
        onTap: () {
          if (!item.isRead && item.id != null) {
            _viewModel.markAsRead(item.id!);
          }
        },
        trailing: IconButton(
          icon: const Icon(Icons.close, size: 18),
          onPressed: () {
            if (item.id != null) {
              _viewModel.deleteNotification(item.id!);
            }
          },
        ),
      ),
    );
  }
}
