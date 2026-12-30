import 'package:flutter/foundation.dart';
import 'package:padhai/models/landmark_case.dart';
import 'package:padhai/models/legal_term.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/repositories/study_repository.dart';

/// ViewModel for the Landmark Cases & Legal Maxims reference hub.
class CaseLawViewModel extends ChangeNotifier {
  final StudyRepository _repository;

  CaseLawViewModel({StudyRepository? repository})
    : _repository = repository ?? StudyRepository();

  String? _selectedSubjectCode;
  String _searchQuery = '';
  bool _bookmarkedOnly = false;
  Set<String> _bookmarkedIds = {};

  String? get selectedSubjectCode => _selectedSubjectCode;
  String get searchQuery => _searchQuery;
  bool get bookmarkedOnly => _bookmarkedOnly;
  Set<String> get bookmarkedIds => Set.unmodifiable(_bookmarkedIds);

  List<Subject> get availableSubjects => _repository.getSubjects();

  List<LandmarkCase> get filteredCases {
    final query = _searchQuery.toLowerCase();
    return _repository
        .getLandmarkCases(subjectCode: _selectedSubjectCode)
        .where((item) {
          if (_bookmarkedOnly && !_bookmarkedIds.contains(item.id)) {
            return false;
          }
          if (query.isEmpty) return true;
          return item.title.toLowerCase().contains(query) ||
              item.topic.toLowerCase().contains(query) ||
              item.held.toLowerCase().contains(query) ||
              item.citation.toLowerCase().contains(query);
        })
        .toList();
  }

  List<LegalTerm> get filteredTerms {
    final query = _searchQuery.toLowerCase();
    final terms = _repository.getLegalTerms();
    if (query.isEmpty) return terms;
    return terms
        .where(
          (t) =>
              t.term.toLowerCase().contains(query) ||
              t.meaning.toLowerCase().contains(query) ||
              t.category.toLowerCase().contains(query) ||
              t.application.toLowerCase().contains(query),
        )
        .toList();
  }

  Future<void> loadBookmarks({String? initialSubjectCode}) async {
    if (initialSubjectCode != null) {
      _selectedSubjectCode = initialSubjectCode;
    }
    _bookmarkedIds = await _repository.getBookmarkedCaseIds();
    notifyListeners();
  }

  void selectSubject(String? subjectCode) {
    _selectedSubjectCode = subjectCode;
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleBookmarkedOnly() {
    _bookmarkedOnly = !_bookmarkedOnly;
    notifyListeners();
  }

  bool isBookmarked(String caseId) => _bookmarkedIds.contains(caseId);

  Future<void> toggleBookmark(String caseId) async {
    final next = !_bookmarkedIds.contains(caseId);
    await _repository.setCaseBookmarked(caseId, next);
    if (next) {
      _bookmarkedIds = {..._bookmarkedIds, caseId};
    } else {
      _bookmarkedIds = {..._bookmarkedIds}..remove(caseId);
    }
    notifyListeners();
  }

  Subject? findSubjectForCase(LandmarkCase item) {
    return _repository.findSubjectByCode(item.subjectCode);
  }
}
