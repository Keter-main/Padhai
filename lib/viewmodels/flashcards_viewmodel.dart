import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:padhai/models/flashcard.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/repositories/study_repository.dart';

/// ViewModel managing interactive revision flashcards and mastery tracking.
class FlashcardsViewModel extends ChangeNotifier {
  final StudyRepository _repository;

  FlashcardsViewModel({StudyRepository? repository})
    : _repository = repository ?? StudyRepository();

  List<Flashcard> _allCards = [];
  String? _selectedSubjectCode;
  bool _needsReviewOnly = false;
  int _currentIndex = 0;
  bool _isFlipped = false;
  bool _isLoading = false;

  String? get selectedSubjectCode => _selectedSubjectCode;
  bool get needsReviewOnly => _needsReviewOnly;
  int get currentIndex => _currentIndex;
  bool get isFlipped => _isFlipped;
  bool get isLoading => _isLoading;

  List<Subject> get availableSubjects => _repository.getSubjects();

  List<Flashcard> get filteredCards {
    return _allCards.where((card) {
      if (_selectedSubjectCode != null &&
          card.subjectCode != _selectedSubjectCode) {
        return false;
      }
      if (_needsReviewOnly && card.isMastered) {
        return false;
      }
      return true;
    }).toList();
  }

  Flashcard? get currentCard {
    final cards = filteredCards;
    if (cards.isEmpty || _currentIndex >= cards.length) return null;
    return cards[_currentIndex];
  }

  int get totalCount => _allCards.length;
  int get masteredCount => _allCards.where((c) => c.isMastered).length;

  Future<void> loadCards({String? initialSubjectCode}) async {
    _isLoading = true;
    if (initialSubjectCode != null) {
      _selectedSubjectCode = initialSubjectCode;
    }
    notifyListeners();

    try {
      _allCards = await _repository.getFlashcards();
      _clampIndex();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectSubject(String? subjectCode) {
    _selectedSubjectCode = subjectCode;
    _currentIndex = 0;
    _isFlipped = false;
    notifyListeners();
  }

  void toggleNeedsReviewOnly() {
    _needsReviewOnly = !_needsReviewOnly;
    _currentIndex = 0;
    _isFlipped = false;
    notifyListeners();
  }

  void flipCard() {
    _isFlipped = !_isFlipped;
    notifyListeners();
  }

  void nextCard() {
    final cards = filteredCards;
    if (cards.isEmpty) return;
    _currentIndex = (_currentIndex + 1) % cards.length;
    _isFlipped = false;
    notifyListeners();
  }

  void previousCard() {
    final cards = filteredCards;
    if (cards.isEmpty) return;
    _currentIndex = (_currentIndex - 1 + cards.length) % cards.length;
    _isFlipped = false;
    notifyListeners();
  }

  void shuffleCards() {
    _allCards.shuffle(Random());
    _currentIndex = 0;
    _isFlipped = false;
    notifyListeners();
  }

  Future<void> markCurrentCard({required bool mastered}) async {
    final card = currentCard;
    if (card == null || card.id == null) return;

    await _repository.setFlashcardMastered(card.id!, mastered);
    final idx = _allCards.indexWhere((c) => c.id == card.id);
    if (idx >= 0) {
      _allCards[idx] = _allCards[idx].copyWith(isMastered: mastered);
    }

    final cards = filteredCards;
    if (cards.isNotEmpty) {
      _currentIndex = (_currentIndex + 1) % cards.length;
    } else {
      _currentIndex = 0;
    }
    _isFlipped = false;
    notifyListeners();
  }

  Future<void> addCustomCard({
    required String subjectCode,
    required String front,
    required String back,
  }) async {
    await _repository.addFlashcard(
      Flashcard(
        subjectCode: subjectCode,
        front: front.trim(),
        back: back.trim(),
        isCustom: true,
      ),
    );
    await loadCards();
  }

  Future<void> deleteCard(int id) async {
    await _repository.deleteFlashcard(id);
    await loadCards();
  }

  void _clampIndex() {
    final count = filteredCards.length;
    if (count == 0) {
      _currentIndex = 0;
    } else if (_currentIndex >= count) {
      _currentIndex = count - 1;
    }
  }
}
