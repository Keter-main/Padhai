import 'package:flutter/foundation.dart';
import 'package:padhai/models/app_notification.dart';
import 'package:padhai/models/study_event.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/notification_service.dart';

/// ViewModel for the Notifications & Study Reminders screen.
class NotificationsViewModel extends ChangeNotifier {
  final StudyRepository _repository;
  final NotificationService _notificationService;

  NotificationsViewModel({
    StudyRepository? repository,
    NotificationService? notificationService,
  }) : _repository = repository ?? StudyRepository(),
       _notificationService =
           notificationService ?? NotificationService.instance;

  List<AppNotification> _notifications = [];
  List<StudyEvent> _upcomingEvents = [];
  bool _isLoading = false;

  List<AppNotification> get notifications => List.unmodifiable(_notifications);
  List<StudyEvent> get upcomingEvents => List.unmodifiable(_upcomingEvents);
  bool get isLoading => _isLoading;
  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _notifications = await _repository.getNotifications();
      final allEvents = await _repository.getEvents();
      final startOfToday = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
      );
      _upcomingEvents = allEvents
          .where((e) => !e.eventDate.isBefore(startOfToday))
          .toList();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> markAsRead(int id) async {
    await _repository.markNotificationRead(id);
    await loadData();
  }

  Future<void> markAllAsRead() async {
    await _repository.markAllNotificationsRead();
    await loadData();
  }

  Future<void> deleteNotification(int id) async {
    await _repository.deleteNotification(id);
    await loadData();
  }

  Future<void> sendTestReminder() async {
    const title = 'Study Reminder';
    const body = 'Time to review your law modules and mock questions!';
    await _notificationService.showNotification(
      id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title: title,
      body: body,
    );
    await _repository.addNotification(
      AppNotification(
        title: title,
        body: body,
        type: 'reminder',
        createdAt: DateTime.now(),
      ),
    );
    await loadData();
  }
}
