import 'package:flutter_test/flutter_test.dart';
import 'package:padhai/data/legal_content.dart';
import 'package:padhai/data/semester8_subjects.dart';
import 'package:padhai/models/app_notification.dart';
import 'package:padhai/models/flashcard.dart';
import 'package:padhai/models/quiz_attempt.dart';
import 'package:padhai/models/study_event.dart';
import 'package:padhai/models/study_file.dart';
import 'package:padhai/models/study_note.dart';
import 'package:padhai/models/study_stats.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/models/user_profile.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/groq_service.dart';
import 'package:padhai/services/pdf_export_service.dart';
import 'package:padhai/viewmodels/case_law_viewmodel.dart';
import 'package:padhai/viewmodels/chat_viewmodel.dart';
import 'package:padhai/viewmodels/exam_guide_viewmodel.dart';
import 'package:padhai/viewmodels/flashcards_viewmodel.dart';
import 'package:padhai/viewmodels/mock_test_viewmodel.dart';
import 'package:padhai/viewmodels/notes_viewmodel.dart';
import 'package:padhai/viewmodels/pomodoro_viewmodel.dart';
import 'package:padhai/viewmodels/profile_viewmodel.dart';
import 'package:padhai/viewmodels/quiz_viewmodel.dart';
import 'package:padhai/viewmodels/study_viewmodel.dart';

class _FakeGroqService extends GroqService {
  @override
  Future<String> generateText(String prompt) async => 'Generated: $prompt';
}

class _FakeStudyRepository extends StudyRepository {
  final List<StudyNote> _notes = [];
  final List<AppNotification> _notifications = [];
  final List<StudyEvent> _events = [];
  final List<Flashcard> _flashcards = defaultFlashcards
      .asMap()
      .entries
      .map((e) => e.value.copyWith(id: e.key + 1))
      .toList();
  final List<QuizAttempt> _quizAttempts = [];
  final Set<String> _bookmarkedCases = {};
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
  Future<List<StudyEvent>> getEvents() async => _events;

  @override
  Future<Map<String, Set<int>>> getAllCompletedModules() async =>
      _completedModules;

  @override
  Future<List<Flashcard>> getFlashcards({String? subjectCode}) async {
    if (subjectCode == null) return List.from(_flashcards);
    return _flashcards.where((c) => c.subjectCode == subjectCode).toList();
  }

  @override
  Future<int> addFlashcard(Flashcard card) async {
    final id = _flashcards.length + 1;
    _flashcards.add(card.copyWith(id: id));
    return id;
  }

  @override
  Future<void> setFlashcardMastered(int id, bool mastered) async {
    final idx = _flashcards.indexWhere((c) => c.id == id);
    if (idx >= 0) {
      _flashcards[idx] = _flashcards[idx].copyWith(isMastered: mastered);
    }
  }

  @override
  Future<int> deleteFlashcard(int id) async {
    _flashcards.removeWhere((c) => c.id == id);
    return 1;
  }

  @override
  Future<int> saveQuizAttempt(QuizAttempt attempt) async {
    _quizAttempts.add(attempt);
    return _quizAttempts.length;
  }

  @override
  Future<List<QuizAttempt>> getQuizAttempts() async => List.from(_quizAttempts);

  @override
  Future<Set<String>> getBookmarkedCaseIds() async =>
      Set.from(_bookmarkedCases);

  @override
  Future<void> setCaseBookmarked(String caseId, bool bookmarked) async {
    if (bookmarked) {
      _bookmarkedCases.add(caseId);
    } else {
      _bookmarkedCases.remove(caseId);
    }
  }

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
    totalModules: allSubjects.fold<int>(
      0,
      (sum, subject) => sum + subject.modules.length,
    ),
    quizAttemptsCount: _quizAttempts.length,
    masteredFlashcards: _flashcards.where((c) => c.isMastered).length,
    totalFlashcards: _flashcards.length,
    studyStreakDays: 3,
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

  test('Multi-semester curriculum and legal references are populated', () {
    expect(availableSemesters.length, 4);
    expect(allSubjects.length, greaterThanOrEqualTo(15));
    expect(landmarkCases.length, greaterThanOrEqualTo(15));
    expect(legalTerms.length, greaterThanOrEqualTo(20));
    expect(practiceQuizQuestions.length, greaterThanOrEqualTo(20));
  });

  test('StudyViewModel switches semesters and filters subjects', () async {
    final repo = _FakeStudyRepository();
    final vm = StudyViewModel(repository: repo);

    await vm.loadStudyData();
    expect(vm.selectedSemester, 'Semester 8');
    expect(vm.filteredSubjects.length, semester8Subjects.length);

    vm.selectSemester('Semester 7');
    expect(vm.filteredSubjects.length, semester7Subjects.length);

    vm.updateSearchQuery('Constitutional');
    expect(vm.filteredSubjects.length, 1);
    expect(vm.filteredSubjects.first.code, 'LC 0701');
  });

  test(
    'FlashcardsViewModel flips, masters, and creates custom flashcards',
    () async {
      final repo = _FakeStudyRepository();
      final vm = FlashcardsViewModel(repository: repo);

      await vm.loadCards(initialSubjectCode: 'LC 0801');
      expect(vm.filteredCards, isNotEmpty);
      expect(vm.isFlipped, isFalse);

      vm.flipCard();
      expect(vm.isFlipped, isTrue);

      await vm.markCurrentCard(mastered: true);
      expect(vm.masteredCount, 1);

      await vm.addCustomCard(
        subjectCode: 'LC 0801',
        front: 'Custom Q',
        back: 'Custom A',
      );
      expect(
        vm.filteredCards.any((c) => c.front == 'Custom Q' && c.isCustom),
        isTrue,
      );
    },
  );

  test(
    'QuizViewModel runs MCQ quiz, scores answers, and saves attempt',
    () async {
      final repo = _FakeStudyRepository();
      final vm = QuizViewModel(repository: repo);

      vm.startQuiz(subjectCode: 'LC 0801');
      expect(vm.isQuizActive, isTrue);
      expect(vm.activeQuestions, isNotEmpty);

      for (var i = 0; i < vm.activeQuestions.length; i++) {
        vm.selectOption(vm.activeQuestions[i].correctIndex);
        if (i + 1 < vm.activeQuestions.length) {
          vm.nextQuestion();
        }
      }

      await vm.submitQuiz();
      expect(vm.isSubmitted, isTrue);
      expect(vm.score, vm.activeQuestions.length);
      expect(vm.recentAttempts.length, 1);
      expect(vm.recentAttempts.first.percentage, 100.0);
    },
  );

  test(
    'CaseLawViewModel filters cases, maxims, and persists bookmarks',
    () async {
      final repo = _FakeStudyRepository();
      final vm = CaseLawViewModel(repository: repo);

      await vm.loadBookmarks();
      expect(vm.filteredCases, isNotEmpty);
      expect(vm.filteredTerms, isNotEmpty);

      final firstCase = vm.filteredCases.first;
      await vm.toggleBookmark(firstCase.id);
      expect(vm.isBookmarked(firstCase.id), isTrue);

      vm.toggleBookmarkedOnly();
      expect(vm.filteredCases.length, 1);

      vm.updateSearchQuery('Ratio');
      expect(vm.filteredTerms.any((t) => t.term == 'Ratio Decidendi'), isTrue);
    },
  );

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
