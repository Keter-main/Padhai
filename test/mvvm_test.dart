import 'package:flutter_test/flutter_test.dart';
import 'package:padhai/data/semester8_subjects.dart';
import 'package:padhai/models/app_notification.dart';
import 'package:padhai/models/study_event.dart';
import 'package:padhai/models/study_file.dart';
import 'package:padhai/models/study_note.dart';
import 'package:padhai/models/study_stats.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/models/user_profile.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/groq_service.dart';
import 'package:padhai/services/pdf_export_service.dart';
import 'package:padhai/viewmodels/chat_viewmodel.dart';
import 'package:padhai/viewmodels/exam_guide_viewmodel.dart';
import 'package:padhai/viewmodels/mock_test_viewmodel.dart';
import 'package:padhai/viewmodels/notes_viewmodel.dart';
import 'package:padhai/viewmodels/pomodoro_viewmodel.dart';
import 'package:padhai/viewmodels/profile_viewmodel.dart';

class _FakeGroqService extends GroqService {
  @override
  Future<String> generateText(String prompt) async => 'Generated: $prompt';
}

class _FakeStudyRepository extends StudyRepository {
  final List<StudyNote> _notes = [];
  final List<AppNotification> _notifications = [];
  final List<StudyEvent> _events = [];
  final Map<String, Set<int>> _completedModules = {};
  UserProfile _profile = const UserProfile();
  String _apiKey = '';
  int _pomodoroToday = 2;

  @override
  Future<List<StudyNote>> getNotesBySubject(String subjectCode) async =>
      _notes.where((n) => n.subjectCode == subjectCode).toList();

  @override
  Future<int> addNote(StudyNote note) async {
    final id = _notes.length + 1;
    _notes.add(note.copyWith(id: id));
    return id;
  }

  @override
  Future<int> updateNote(StudyNote note) async {
    final idx = _notes.indexWhere((n) => n.id == note.id);
    if (idx >= 0) _notes[idx] = note;
    return 1;
  }

  @override
  Future<int> deleteNote(int id) async {
    _notes.removeWhere((n) => n.id == id);
    return 1;
  }

  @override
  Future<int> addNotification(AppNotification notification) async {
    _notifications.add(notification);
    return _notifications.length;
  }

  @override
  Future<List<AppNotification>> getNotifications() async => _notifications;

  @override
  Future<int> getTodayPomodoroCount() async => _pomodoroToday;

  @override
  Future<void> recordPomodoroSession(int durationMinutes) async {
    _pomodoroToday++;
  }

  @override
  Future<UserProfile> getUserProfile() async => _profile;

  @override
  Future<void> saveUserProfile(UserProfile profile) async {
    _profile = profile;
  }

  @override
  Future<String> getGroqApiKey() async => _apiKey;

  @override
  Future<void> saveGroqApiKey(String key) async {
    _apiKey = key.trim();
  }

  @override
  Future<StudyStats> getStudyStats() async => StudyStats(
    totalFiles: 1,
    totalNotes: _notes.length,
    totalEvents: _events.length,
    pomodoroSessionsToday: _pomodoroToday,
    totalPomodoroSessions: _pomodoroToday + 3,
    completedModules: _completedModules.values.fold<int>(
      0,
      (sum, set) => sum + set.length,
    ),
    totalModules: semester8Subjects.fold<int>(
      0,
      (sum, subject) => sum + subject.modules.length,
    ),
  );
}

void main() {
  test('StudyFile and StudyNote map round-trip', () {
    final now = DateTime(2026, 12, 30, 8, 30);
    final file = StudyFile(
      id: 1,
      subjectCode: 'LC 0801',
      filePath: '/docs/labour_notes.pdf',
      summary: 'Summary text',
      uploadedAt: now,
    );
    final restoredFile = StudyFile.fromMap(file.toMap());
    expect(restoredFile.fileName, 'labour_notes.pdf');
    expect(restoredFile.hasSummary, isTrue);

    final note = StudyNote(
      id: 2,
      subjectCode: 'LC 0802',
      title: 'Kelsen Theory',
      content: 'Grundnorm notes',
      updatedAt: now,
    );
    final restoredNote = StudyNote.fromMap(note.toMap());
    expect(restoredNote.title, 'Kelsen Theory');
    expect(restoredNote.content, 'Grundnorm notes');
  });

  test('PdfExportService strips markdown cleanly', () {
    final service = PdfExportService();
    const raw = '### Heading\n**Bold** and *italic*\n> Quote `code`';
    expect(service.stripMarkdown(raw), 'Heading\nBold and italic\nQuote code');
  });

  test(
    'NotesViewModel creates, searches, updates, and deletes notes',
    () async {
      final repo = _FakeStudyRepository();
      final vm = NotesViewModel(
        subject: semester8Subjects.first,
        repository: repo,
      );

      await vm.saveNote(title: 'Factories Act', content: 'Safety rules');
      expect(vm.notes.length, 1);

      vm.updateSearchQuery('safety');
      expect(vm.filteredNotes.length, 1);

      vm.updateSearchQuery('jurisprudence');
      expect(vm.filteredNotes, isEmpty);

      await vm.deleteNote(vm.notes.first.id!);
      expect(vm.notes, isEmpty);
    },
  );

  test('ProfileViewModel updates profile and Groq API key', () async {
    final repo = _FakeStudyRepository();
    final vm = ProfileViewModel(repository: repo);

    await vm.loadProfileData();
    expect(vm.profile.name, 'User');
    expect(vm.hasConfiguredApiKey, isFalse);

    await vm.updateProfile(
      name: 'Aryan',
      semester: 'Semester 8',
      college: 'ILS Law',
      targetExam: 'LLB Finals',
    );
    await vm.updateGroqApiKey('test-key');

    expect(vm.profile.name, 'Aryan');
    expect(vm.hasConfiguredApiKey, isTrue);
  });

  test(
    'PomodoroViewModel loads sessions, switches presets, and completes phase',
    () async {
      final repo = _FakeStudyRepository();
      final vm = PomodoroViewModel(repository: repo);

      await vm.loadTodaySessions();
      expect(vm.completedSessions, 2);

      vm.setPreset(studyMinutes: 50, breakMinutes: 10);
      expect(vm.formattedTime, '50:00');

      await vm.completePhase();
      expect(vm.completedSessions, 3);
      expect(vm.isStudyPhase, isFalse);
      expect(vm.consumeNotification(), isNotNull);
    },
  );

  test(
    'Chat, ExamGuide, and MockTest ViewModels validate and generate',
    () async {
      final repo = _FakeStudyRepository();
      final ai = _FakeGroqService();

      final chatVm = ChatViewModel(groqService: ai, repository: repo);
      expect(chatVm.startChat(), isFalse);
      chatVm.selectSubject('Jurisprudence');
      chatVm.updateTopic('Positivism');
      expect(chatVm.startChat(), isTrue);
      await chatVm.sendMessage('Explain Austin');
      expect(chatVm.messages.last.text, contains('Explain Austin'));

      final guideVm = ExamGuideViewModel(groqService: ai, repository: repo);
      expect(await guideVm.generatePlan(), isNotNull);
      guideVm.selectSubject(semester8Subjects.first.title);
      guideVm.setDeadline(DateTime.now().add(const Duration(days: 5)));
      expect(await guideVm.generatePlan(), isNull);
      expect(guideVm.generatedPlan, isNotNull);

      final mockVm = MockTestViewModel(groqService: ai, repository: repo);
      expect(
        await mockVm.generatePaper(title: 'Finals', marks: '100'),
        isNotNull,
      );
      final Subject subject = semester8Subjects.first;
      mockVm.selectSubject(subject.title);
      mockVm.toggleModule(subject.modules.first.title, true);
      expect(await mockVm.generatePaper(title: 'Finals', marks: '100'), isNull);
      expect(mockVm.generatedPaper, isNotNull);
    },
  );
}
