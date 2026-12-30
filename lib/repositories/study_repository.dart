import 'package:padhai/data/database_helper.dart';
import 'package:padhai/data/semester8_subjects.dart';
import 'package:padhai/models/app_notification.dart';
import 'package:padhai/models/study_event.dart';
import 'package:padhai/models/study_file.dart';
import 'package:padhai/models/study_note.dart';
import 'package:padhai/models/study_stats.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/models/user_profile.dart';
import 'package:padhai/services/groq_service.dart';

/// Repository abstracting subject catalog and local SQLite persistence.
class StudyRepository {
  final DatabaseHelper _dbHelper;

  StudyRepository({DatabaseHelper? dbHelper})
    : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  List<Subject> getSubjects() => semester8Subjects;

  Subject? findSubjectByCode(String code) {
    return semester8Subjects.where((s) => s.code == code).firstOrNull;
  }

  Subject? findSubjectByTitle(String title) {
    return semester8Subjects.where((s) => s.title == title).firstOrNull;
  }

  Future<Subject?> getLastStudiedSubject() async {
    final code = await _dbHelper.getLastStudied();
    if (code == null) return null;
    return findSubjectByCode(code);
  }

  Future<void> setLastStudied(String subjectCode) {
    return _dbHelper.setLastStudied(subjectCode);
  }

  // --- Files ---

  Future<List<StudyFile>> getFilesBySubject(String subjectCode) async {
    final rows = await _dbHelper.getFilesBySubject(subjectCode);
    return rows.map(StudyFile.fromMap).toList();
  }

  Future<int> addFile(StudyFile file) {
    return _dbHelper.insertFile(file.toMap());
  }

  Future<void> updateFileSummary(int id, String summary) {
    return _dbHelper.updateFileSummary(id, summary);
  }

  Future<int> deleteFile(int id) {
    return _dbHelper.deleteFile(id);
  }

  // --- Events ---

  Future<List<StudyEvent>> getEvents() async {
    final rows = await _dbHelper.getEvents();
    return rows.map(StudyEvent.fromMap).toList();
  }

  Future<int> addEvent(StudyEvent event) {
    return _dbHelper.insertEvent(event.toMap());
  }

  Future<int> deleteEvent(int id) {
    return _dbHelper.deleteEvent(id);
  }

  // --- Personal Notes ---

  Future<List<StudyNote>> getNotesBySubject(String subjectCode) async {
    final rows = await _dbHelper.getNotesBySubject(subjectCode);
    return rows.map(StudyNote.fromMap).toList();
  }

  Future<int> addNote(StudyNote note) {
    return _dbHelper.insertNote(note.toMap());
  }

  Future<int> updateNote(StudyNote note) {
    if (note.id == null) {
      return _dbHelper.insertNote(note.toMap());
    }
    return _dbHelper.updateNote(note.id!, note.toMap());
  }

  Future<int> deleteNote(int id) {
    return _dbHelper.deleteNote(id);
  }

  // --- Completed Modules & Progress ---

  Future<Set<int>> getCompletedModulesBySubject(String subjectCode) {
    return _dbHelper.getCompletedModulesBySubject(subjectCode);
  }

  Future<Map<String, Set<int>>> getAllCompletedModules() {
    return _dbHelper.getAllCompletedModules();
  }

  Future<void> setModuleCompleted({
    required String subjectCode,
    required int moduleIndex,
    required bool completed,
  }) {
    return _dbHelper.setModuleCompleted(subjectCode, moduleIndex, completed);
  }

  Future<double> getSubjectProgress(Subject subject) async {
    if (subject.modules.isEmpty) return 0.0;
    final completed = await _dbHelper.getCompletedModulesBySubject(
      subject.code,
    );
    return completed.length / subject.modules.length;
  }

  // --- Pomodoro Sessions ---

  Future<void> recordPomodoroSession(int durationMinutes) {
    return _dbHelper.insertPomodoroSession(durationMinutes);
  }

  Future<int> getTodayPomodoroCount() {
    return _dbHelper.getTodayPomodoroCount();
  }

  // --- Profile & Settings ---

  Future<UserProfile> getUserProfile() async {
    final row = await _dbHelper.getUserProfile();
    if (row == null) return const UserProfile();
    return UserProfile.fromMap(row);
  }

  Future<void> saveUserProfile(UserProfile profile) {
    return _dbHelper.saveUserProfile(profile.toMap());
  }

  Future<String> getGroqApiKey() async {
    return (await _dbHelper.getSetting(GroqService.groqApiKeySettingKey)) ?? '';
  }

  Future<void> saveGroqApiKey(String key) {
    return _dbHelper.setSetting(GroqService.groqApiKeySettingKey, key.trim());
  }

  // --- Notifications ---

  Future<List<AppNotification>> getNotifications() async {
    final rows = await _dbHelper.getNotifications();
    return rows.map(AppNotification.fromMap).toList();
  }

  Future<int> getUnreadNotificationCount() {
    return _dbHelper.getUnreadNotificationCount();
  }

  Future<int> addNotification(AppNotification notification) {
    return _dbHelper.insertNotification(notification.toMap());
  }

  Future<void> markNotificationRead(int id) {
    return _dbHelper.markNotificationRead(id);
  }

  Future<void> markAllNotificationsRead() {
    return _dbHelper.markAllNotificationsRead();
  }

  Future<void> deleteNotification(int id) {
    return _dbHelper.deleteNotification(id);
  }

  // --- Aggregated Stats ---

  Future<StudyStats> getStudyStats() async {
    final totalFiles = await _dbHelper.getFilesCount();
    final totalNotes = await _dbHelper.getNotesCount();
    final totalEvents = await _dbHelper.getEventsCount();
    final pomodoroToday = await _dbHelper.getTodayPomodoroCount();
    final pomodoroTotal = await _dbHelper.getTotalPomodoroCount();
    final completedMap = await _dbHelper.getAllCompletedModules();

    final totalModules = semester8Subjects.fold<int>(
      0,
      (sum, subject) => sum + subject.modules.length,
    );
    final completedModules = completedMap.values.fold<int>(
      0,
      (sum, indices) => sum + indices.length,
    );

    return StudyStats(
      totalFiles: totalFiles,
      totalNotes: totalNotes,
      totalEvents: totalEvents,
      pomodoroSessionsToday: pomodoroToday,
      totalPomodoroSessions: pomodoroTotal,
      completedModules: completedModules,
      totalModules: totalModules,
    );
  }
}
