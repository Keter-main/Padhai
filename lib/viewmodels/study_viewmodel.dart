import 'package:flutter/foundation.dart';
import 'package:padhai/models/app_notification.dart';
import 'package:padhai/models/study_event.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/notification_service.dart';
import 'package:table_calendar/table_calendar.dart';

/// ViewModel for the Study Hub screen, multi-semester catalog, and Study Calendar.
class StudyViewModel extends ChangeNotifier {
  final StudyRepository _repository;
  final NotificationService _notificationService;

  StudyViewModel({
    StudyRepository? repository,
    NotificationService? notificationService,
  }) : _repository = repository ?? StudyRepository(),
       _notificationService =
           notificationService ?? NotificationService.instance;

  String _selectedSemester = 'Semester 8';
  String _searchQuery = '';
  List<StudyEvent> _events = [];
  Map<String, Set<int>> _completedModules = {};
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  String get selectedSemester => _selectedSemester;
  List<String> get availableSemesters => _repository.getAvailableSemesters();
  String get searchQuery => _searchQuery;
  List<StudyEvent> get events => List.unmodifiable(_events);
  DateTime get focusedDay => _focusedDay;
  DateTime? get selectedDay => _selectedDay;

  List<Subject> get filteredSubjects {
    final subjects = _repository.getSubjects(semester: _selectedSemester);
    if (_searchQuery.isEmpty) return subjects;
    final query = _searchQuery.toLowerCase();
    return subjects
        .where(
          (s) =>
              s.title.toLowerCase().contains(query) ||
              s.subtitle.toLowerCase().contains(query) ||
              s.code.toLowerCase().contains(query),
        )
        .toList();
  }

  double getProgressForSubject(Subject subject) {
    if (subject.modules.isEmpty) return 0.0;
    final completedCount = _completedModules[subject.code]?.length ?? 0;
    return completedCount / subject.modules.length;
  }

  int getCompletedCountForSubject(Subject subject) {
    return _completedModules[subject.code]?.length ?? 0;
  }

  void selectSemester(String semester) {
    if (_selectedSemester == semester) return;
    _selectedSemester = semester;
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> loadStudyData() async {
    _events = await _repository.getEvents();
    _completedModules = await _repository.getAllCompletedModules();
    notifyListeners();
  }

  Future<void> loadEvents() => loadStudyData();

  List<StudyEvent> getEventsForDay(DateTime day) {
    return _events.where((e) => isSameDay(e.eventDate, day)).toList();
  }

  void selectDay(DateTime selectedDay, DateTime focusedDay) {
    _selectedDay = selectedDay;
    _focusedDay = focusedDay;
    notifyListeners();
  }

  void updateFocusedDay(DateTime focusedDay) {
    _focusedDay = focusedDay;
  }

  Future<void> addEvent({required String title, required DateTime date}) async {
    final trimmedTitle = title.trim();
    await _repository.addEvent(
      StudyEvent(
        title: trimmedTitle,
        description: 'Study event',
        eventDate: date,
      ),
    );
    final dateLabel = '${date.day}/${date.month}/${date.year}';
    await _repository.addNotification(
      AppNotification(
        title: 'Event Scheduled: $trimmedTitle',
        body: 'Scheduled for $dateLabel',
        type: 'event',
        createdAt: DateTime.now(),
      ),
    );
    await _notificationService.showNotification(
      id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title: 'Event Saved: $trimmedTitle',
      body: 'Scheduled for $dateLabel',
    );
    await loadEvents();
  }

  Future<void> deleteEvent(int id) async {
    await _repository.deleteEvent(id);
    await loadEvents();
  }
}
