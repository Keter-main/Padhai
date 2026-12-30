import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:padhai/models/app_notification.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/notification_service.dart';

/// ViewModel managing Pomodoro study/break timer state and session persistence.
class PomodoroViewModel extends ChangeNotifier {
  final StudyRepository _repository;
  final NotificationService _notificationService;

  PomodoroViewModel({
    StudyRepository? repository,
    NotificationService? notificationService,
  }) : _repository = repository ?? StudyRepository(),
       _notificationService =
           notificationService ?? NotificationService.instance;

  int _studyMinutes = 25;
  int _breakMinutes = 5;
  int _secondsRemaining = 25 * 60;
  bool _isRunning = false;
  bool _isStudyPhase = true;
  int _completedSessions = 0;
  Timer? _timer;
  String? _pendingNotification;

  int get studyMinutes => _studyMinutes;
  int get breakMinutes => _breakMinutes;
  int get secondsRemaining => _secondsRemaining;
  bool get isRunning => _isRunning;
  bool get isStudyPhase => _isStudyPhase;
  int get completedSessions => _completedSessions;

  double get progress {
    final total = _isStudyPhase ? _studyMinutes * 60 : _breakMinutes * 60;
    if (total == 0) return 0;
    return (total - _secondsRemaining) / total;
  }

  String get formattedTime {
    final mins = _secondsRemaining ~/ 60;
    final secs = _secondsRemaining % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  Future<void> loadTodaySessions() async {
    _completedSessions = await _repository.getTodayPomodoroCount();
    notifyListeners();
  }

  void setPreset({required int studyMinutes, required int breakMinutes}) {
    if (_isRunning) return;
    _studyMinutes = studyMinutes;
    _breakMinutes = breakMinutes;
    _secondsRemaining = _isStudyPhase ? _studyMinutes * 60 : _breakMinutes * 60;
    notifyListeners();
  }

  String? consumeNotification() {
    final message = _pendingNotification;
    _pendingNotification = null;
    return message;
  }

  void startTimer() {
    if (_isRunning) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        notifyListeners();
      } else {
        completePhase();
      }
    });
    _isRunning = true;
    notifyListeners();
  }

  void pauseTimer() {
    _timer?.cancel();
    _isRunning = false;
    notifyListeners();
  }

  void resetTimer() {
    _timer?.cancel();
    _isRunning = false;
    _secondsRemaining = _isStudyPhase ? _studyMinutes * 60 : _breakMinutes * 60;
    notifyListeners();
  }

  Future<void> completePhase({bool persistSession = true}) async {
    _timer?.cancel();
    if (_isStudyPhase) {
      _completedSessions++;
      _isStudyPhase = false;
      _secondsRemaining = _breakMinutes * 60;
      _isRunning = false;
      _pendingNotification = 'Great work! Take a $_breakMinutes-minute break.';

      if (persistSession) {
        await _repository.recordPomodoroSession(_studyMinutes);
        await _repository.addNotification(
          AppNotification(
            title: 'Pomodoro Session Complete',
            body:
                'Completed $_studyMinutes minutes of focused study. Take a $_breakMinutes-minute break!',
            type: 'pomodoro',
            createdAt: DateTime.now(),
          ),
        );
        await _notificationService.showNotification(
          id: 2001,
          title: 'Pomodoro Complete!',
          body: 'Great work! Take a $_breakMinutes-minute break.',
        );
      }
    } else {
      _isStudyPhase = true;
      _secondsRemaining = _studyMinutes * 60;
      _isRunning = false;
      _pendingNotification = 'Break over! Ready for another session?';

      if (persistSession) {
        await _notificationService.showNotification(
          id: 2002,
          title: 'Break Over',
          body: 'Ready for another $_studyMinutes-minute study session?',
        );
      }
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
