import 'package:padhai/data/database_helper.dart';
import 'package:padhai/data/legal_content.dart';
import 'package:padhai/data/semester8_subjects.dart';
import 'package:padhai/models/app_notification.dart';
import 'package:padhai/models/flashcard.dart';
import 'package:padhai/models/landmark_case.dart';
import 'package:padhai/models/legal_term.dart';
import 'package:padhai/models/quiz_attempt.dart';
import 'package:padhai/models/quiz_question.dart';
import 'package:padhai/models/study_event.dart';
import 'package:padhai/models/study_file.dart';
import 'package:padhai/models/study_note.dart';
import 'package:padhai/models/study_stats.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/models/user_profile.dart';
import 'package:padhai/services/groq_service.dart';

/// Repository abstracting multi-semester curriculum, curated legal references, and SQLite persistence.
class StudyRepository {
  static const String _flashcardsSeededKey = 'flashcards_seeded_v1';

  final DatabaseHelper _dbHelper;

  StudyRepository({DatabaseHelper? dbHelper})
    : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  List<String> getAvailableSemesters() => availableSemesters;

  List<Subject> getSubjects({String? semester}) {
    if (semester != null && subjectsBySemester.containsKey(semester)) {
      return subjectsBySemester[semester]!;
    }
    return allSubjects;
  }

  Subject? findSubjectByCode(String code) {
    return allSubjects.where((s) => s.code == code).firstOrNull;
  }

  Subject? findSubjectByTitle(String title) {
    return allSubjects.where((s) => s.title == title).firstOrNull;
  }

  List<LandmarkCase> getLandmarkCases({String? subjectCode}) {
    if (subjectCode == null) return landmarkCases;
    return landmarkCases.where((c) => c.subjectCode == subjectCode).toList();
  }

  List<LegalTerm> getLegalTerms() => legalTerms;

  List<StudyNote> getCuratedStudyNotes() => curatedStudyNotes;

  List<QuizQuestion> getQuizQuestions({String? subjectCode}) {
    if (subjectCode == null) return practiceQuizQuestions;
    return practiceQuizQuestions
        .where((q) => q.subjectCode == subjectCode)
        .toList();
  }

  Future<Subject?> getLastStudiedSubject() async {
    final code = await _dbHelper.getLastStudied();
    if (code == null) return null;
    return findSubjectByCode(code);
  }

  Future<void> setLastStudied(String subjectCode) async {
    await _dbHelper.setLastStudied(subjectCode);
    await recordStudyActivityToday();
  }

  // --- Study Activity & Streak ---

  String _formatDateKey(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Future<void> recordStudyActivityToday() {
    return _dbHelper.recordStudyActivity(_formatDateKey(DateTime.now()));
  }

  Future<int> getStudyStreakDays() async {
    final dateKeys = (await _dbHelper.getStudyActivityDates()).toSet();
    if (dateKeys.isEmpty) return 0;

    var cursor = DateTime.now();
    var key = _formatDateKey(cursor);
    if (!dateKeys.contains(key)) {
      cursor = cursor.subtract(const Duration(days: 1));
      key = _formatDateKey(cursor);
      if (!dateKeys.contains(key)) return 0;
    }

    var streak = 0;
    while (dateKeys.contains(_formatDateKey(cursor))) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  // --- Files ---

  Future<List<StudyFile>> getFilesBySubject(String subjectCode) async {
    final rows = await _dbHelper.getFilesBySubject(subjectCode);
    return rows.map(StudyFile.fromMap).toList();
  }

  Future<int> addFile(StudyFile file) async {
    await recordStudyActivityToday();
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

  Future<List<StudyNote>> getRecentNotes({int limit = 5}) async {
    final rows = await _dbHelper.getRecentNotes(limit: limit);
    return rows.map(StudyNote.fromMap).toList();
  }

  Future<int> addNote(StudyNote note) async {
    await recordStudyActivityToday();
    return _dbHelper.insertNote(note.toMap());
  }

  Future<int> updateNote(StudyNote note) async {
    await recordStudyActivityToday();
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
  }) async {
    if (completed) {
      await recordStudyActivityToday();
    }
    await _dbHelper.setModuleCompleted(subjectCode, moduleIndex, completed);
  }

  Future<double> getSubjectProgress(Subject subject) async {
    if (subject.modules.isEmpty) return 0.0;
    final completed = await _dbHelper.getCompletedModulesBySubject(
      subject.code,
    );
    return completed.length / subject.modules.length;
  }

  // --- Flashcards ---

  Future<void> _ensureFlashcardsSeeded() async {
    final seeded = await _dbHelper.getSetting(_flashcardsSeededKey);
    if (seeded == '1') return;

    for (final card in defaultFlashcards) {
      await _dbHelper.insertFlashcard(card.toMap());
    }
    await _dbHelper.setSetting(_flashcardsSeededKey, '1');
  }

  Future<List<Flashcard>> getFlashcards({String? subjectCode}) async {
    await _ensureFlashcardsSeeded();
    final rows = await _dbHelper.getFlashcards(subjectCode: subjectCode);
    return rows.map(Flashcard.fromMap).toList();
  }

  Future<int> addFlashcard(Flashcard card) async {
    await _ensureFlashcardsSeeded();
    await recordStudyActivityToday();
    return _dbHelper.insertFlashcard(card.toMap());
  }

  Future<void> setFlashcardMastered(int id, bool mastered) async {
    await recordStudyActivityToday();
    await _dbHelper.setFlashcardMastered(id, mastered);
  }

  Future<int> deleteFlashcard(int id) {
    return _dbHelper.deleteFlashcard(id);
  }

  // --- Quiz Attempts ---

  Future<int> saveQuizAttempt(QuizAttempt attempt) async {
    await recordStudyActivityToday();
    return _dbHelper.insertQuizAttempt(attempt.toMap());
  }

  Future<List<QuizAttempt>> getQuizAttempts() async {
    final rows = await _dbHelper.getQuizAttempts();
    return rows.map(QuizAttempt.fromMap).toList();
  }

  // --- Bookmarked Cases ---

  Future<Set<String>> getBookmarkedCaseIds() {
    return _dbHelper.getBookmarkedCaseIds();
  }

  Future<void> setCaseBookmarked(String caseId, bool bookmarked) {
    return _dbHelper.setCaseBookmarked(caseId, bookmarked);
  }

  // --- Pomodoro Sessions ---

  Future<void> recordPomodoroSession(int durationMinutes) async {
    await recordStudyActivityToday();
    await _dbHelper.insertPomodoroSession(durationMinutes);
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
    final flashcards = await getFlashcards();
    final quizAttempts = await getQuizAttempts();
    final streak = await getStudyStreakDays();

    final totalModules = allSubjects.fold<int>(
      0,
      (sum, subject) => sum + subject.modules.length,
    );
    final completedModules = completedMap.values.fold<int>(
      0,
      (sum, indices) => sum + indices.length,
    );
    final masteredFlashcards = flashcards.where((c) => c.isMastered).length;
    final avgQuiz = quizAttempts.isEmpty
        ? 0.0
        : quizAttempts.fold<double>(0.0, (sum, a) => sum + a.percentage) /
              quizAttempts.length;

    return StudyStats(
      totalFiles: totalFiles,
      totalNotes: totalNotes,
      totalEvents: totalEvents,
      pomodoroSessionsToday: pomodoroToday,
      totalPomodoroSessions: pomodoroTotal,
      completedModules: completedModules,
      totalModules: totalModules,
      quizAttemptsCount: quizAttempts.length,
      averageQuizScorePercent: avgQuiz,
      masteredFlashcards: masteredFlashcards,
      totalFlashcards: flashcards.length,
      studyStreakDays: streak,
    );
  }
}
