import 'package:flutter/foundation.dart';
import 'package:padhai/models/study_note.dart';
import 'package:padhai/models/study_stats.dart';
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
  StudyStats _stats = const StudyStats();
  List<StudyNote> _recentNotes = [];

  Subject? get lastStudiedSubject => _lastStudiedSubject;
  double get lastStudiedProgress => _lastStudiedProgress;
  UserProfile get userProfile => _userProfile;
  int get unreadNotificationCount => _unreadNotificationCount;
  StudyStats get stats => _stats;

  /// Combines user's saved personal notes with curated Indian Law revision notes.
  List<StudyNote> get continueNotes {
    final curated = _repository.getCuratedStudyNotes();
    if (_recentNotes.isEmpty) return curated;
    final seenTitles = _recentNotes.map((n) => n.title).toSet();
    return [
      ..._recentNotes,
      ...curated.where((n) => !seenTitles.contains(n.title)),
    ];
  }

  Future<void> loadDashboard() async {
    _userProfile = await _repository.getUserProfile();
    _unreadNotificationCount = await _repository.getUnreadNotificationCount();
    _stats = await _repository.getStudyStats();
    _recentNotes = await _repository.getRecentNotes(limit: 4);
    final subject = await _repository.getLastStudiedSubject();
    _lastStudiedSubject = subject;
    if (subject != null) {
      _lastStudiedProgress = await _repository.getSubjectProgress(subject);
    } else {
      _lastStudiedProgress = 0.0;
    }
    notifyListeners();
  }

  Future<void> saveNoteToPersonal(StudyNote note) async {
    await _repository.addNote(
      StudyNote(
        subjectCode: note.subjectCode,
        title: note.title,
        content: note.content,
        updatedAt: DateTime.now(),
      ),
    );
    await loadDashboard();
  }

  Subject? findSubjectByCode(String code) =>
      _repository.findSubjectByCode(code);

  Future<void> loadLastStudied() => loadDashboard();
}
