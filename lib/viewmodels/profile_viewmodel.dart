import 'package:flutter/foundation.dart';
import 'package:padhai/models/study_stats.dart';
import 'package:padhai/models/user_profile.dart';
import 'package:padhai/repositories/study_repository.dart';

/// ViewModel for the Profile dashboard, user preferences, and AI API key settings.
class ProfileViewModel extends ChangeNotifier {
  final StudyRepository _repository;

  ProfileViewModel({StudyRepository? repository})
    : _repository = repository ?? StudyRepository();

  UserProfile _profile = const UserProfile();
  StudyStats _stats = const StudyStats();
  String _groqApiKey = '';
  bool _isLoading = false;

  UserProfile get profile => _profile;
  StudyStats get stats => _stats;
  String get groqApiKey => _groqApiKey;
  bool get isLoading => _isLoading;
  bool get hasConfiguredApiKey =>
      _groqApiKey.isNotEmpty && _groqApiKey != 'xxxxxxxx';

  Future<void> loadProfileData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _profile = await _repository.getUserProfile();
      _stats = await _repository.getStudyStats();
      _groqApiKey = await _repository.getGroqApiKey();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateProfile({
    required String name,
    required String semester,
    required String college,
    required String targetExam,
  }) async {
    final updated = UserProfile(
      name: name.trim().isEmpty ? 'User' : name.trim(),
      semester: semester.trim().isEmpty ? 'Semester 8' : semester.trim(),
      college: college.trim().isEmpty ? 'Law School' : college.trim(),
      targetExam: targetExam.trim().isEmpty
          ? 'University Semester Exams'
          : targetExam.trim(),
    );
    await _repository.saveUserProfile(updated);
    _profile = updated;
    notifyListeners();
  }

  Future<void> updateGroqApiKey(String key) async {
    await _repository.saveGroqApiKey(key);
    _groqApiKey = key.trim();
    notifyListeners();
  }
}
