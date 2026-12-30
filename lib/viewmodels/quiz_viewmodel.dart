import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:padhai/models/quiz_attempt.dart';
import 'package:padhai/models/quiz_question.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/repositories/study_repository.dart';

/// ViewModel managing offline MCQ practice quizzes and attempt history.
class QuizViewModel extends ChangeNotifier {
  final StudyRepository _repository;

  QuizViewModel({StudyRepository? repository})
    : _repository = repository ?? StudyRepository();

  String? _selectedSubjectCode;
  List<QuizQuestion> _activeQuestions = [];
  final Map<int, int> _selectedAnswers = {};
  int _currentIndex = 0;
  bool _isQuizActive = false;
  bool _isSubmitted = false;
  List<QuizAttempt> _recentAttempts = [];

  String? get selectedSubjectCode => _selectedSubjectCode;
  List<QuizQuestion> get activeQuestions => List.unmodifiable(_activeQuestions);
  Map<int, int> get selectedAnswers => Map.unmodifiable(_selectedAnswers);
  int get currentIndex => _currentIndex;
  bool get isQuizActive => _isQuizActive;
  bool get isSubmitted => _isSubmitted;
  List<QuizAttempt> get recentAttempts => List.unmodifiable(_recentAttempts);

  List<Subject> get availableSubjects {
    final codesWithQuestions = _repository
        .getQuizQuestions()
        .map((q) => q.subjectCode)
        .toSet();
    return _repository
        .getSubjects()
        .where((s) => codesWithQuestions.contains(s.code))
        .toList();
  }

  QuizQuestion? get currentQuestion {
    if (_activeQuestions.isEmpty || _currentIndex >= _activeQuestions.length) {
      return null;
    }
    return _activeQuestions[_currentIndex];
  }

  int get answeredCount => _selectedAnswers.length;

  int get score {
    var total = 0;
    for (var i = 0; i < _activeQuestions.length; i++) {
      if (_selectedAnswers[i] == _activeQuestions[i].correctIndex) {
        total++;
      }
    }
    return total;
  }

  Future<void> loadAttempts() async {
    _recentAttempts = await _repository.getQuizAttempts();
    notifyListeners();
  }

  void selectSubjectFilter(String? subjectCode) {
    _selectedSubjectCode = subjectCode;
    notifyListeners();
  }

  void startQuiz({String? subjectCode, int maxQuestions = 10}) {
    if (subjectCode != null) {
      _selectedSubjectCode = subjectCode;
    }
    final pool = List<QuizQuestion>.from(
      _repository.getQuizQuestions(subjectCode: _selectedSubjectCode),
    );
    pool.shuffle(Random());
    _activeQuestions = pool.take(maxQuestions).toList();
    _selectedAnswers.clear();
    _currentIndex = 0;
    _isSubmitted = false;
    _isQuizActive = _activeQuestions.isNotEmpty;
    notifyListeners();
  }

  void selectOption(int optionIndex) {
    if (_isSubmitted) return;
    _selectedAnswers[_currentIndex] = optionIndex;
    notifyListeners();
  }

  void nextQuestion() {
    if (_currentIndex + 1 < _activeQuestions.length) {
      _currentIndex++;
      notifyListeners();
    }
  }

  void previousQuestion() {
    if (_currentIndex > 0) {
      _currentIndex--;
      notifyListeners();
    }
  }

  Future<void> submitQuiz() async {
    if (_isSubmitted || _activeQuestions.isEmpty) return;
    _isSubmitted = true;

    final code = _selectedSubjectCode ?? 'MIXED';
    final subjectTitle = _selectedSubjectCode == null
        ? 'Mixed Law Practice'
        : (_repository.findSubjectByCode(_selectedSubjectCode!)?.title ??
              _selectedSubjectCode!);

    await _repository.saveQuizAttempt(
      QuizAttempt(
        subjectCode: code,
        subjectTitle: subjectTitle,
        score: score,
        totalQuestions: _activeQuestions.length,
        attemptedAt: DateTime.now(),
      ),
    );
    await loadAttempts();
  }

  void exitQuiz() {
    _isQuizActive = false;
    _isSubmitted = false;
    _activeQuestions = [];
    _selectedAnswers.clear();
    _currentIndex = 0;
    notifyListeners();
  }
}
