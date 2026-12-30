import 'package:flutter/foundation.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/models/user_profile.dart';
import 'package:padhai/repositories/study_repository.dart';

/// ViewModel for the Home screen.
class HomeViewModel extends ChangeNotifier {
  final StudyRepository _repository;

  HomeViewModel({StudyRepository? repository})
    : _repository = repository ?? StudyRepository();

  Subject? _lastStudiedSubject;
  double _lastStudiedProgress = 0.0;
  UserProfile _userProfile = const UserProfile();
  int _unreadNotificationCount = 0;

  Subject? get lastStudiedSubject => _lastStudiedSubject;
  double get lastStudiedProgress => _lastStudiedProgress;
  UserProfile get userProfile => _userProfile;
  int get unreadNotificationCount => _unreadNotificationCount;

  Future<void> loadDashboard() async {
    _userProfile = await _repository.getUserProfile();
    _unreadNotificationCount = await _repository.getUnreadNotificationCount();
    final subject = await _repository.getLastStudiedSubject();
    _lastStudiedSubject = subject;
    if (subject != null) {
      _lastStudiedProgress = await _repository.getSubjectProgress(subject);
    } else {
      _lastStudiedProgress = 0.0;
    }
    notifyListeners();
  }

  Future<void> loadLastStudied() => loadDashboard();
}
