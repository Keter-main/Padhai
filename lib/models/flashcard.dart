/// Represents a revision flashcard for active recall study.
class Flashcard {
  final int? id;
  final String subjectCode;
  final String front;
  final String back;
  final bool isMastered;
  final bool isCustom;

  const Flashcard({
    this.id,
    required this.subjectCode,
    required this.front,
    required this.back,
    this.isMastered = false,
    this.isCustom = false,
  });

  Flashcard copyWith({
    int? id,
    String? subjectCode,
    String? front,
    String? back,
    bool? isMastered,
    bool? isCustom,
  }) {
    return Flashcard(
      id: id ?? this.id,
      subjectCode: subjectCode ?? this.subjectCode,
      front: front ?? this.front,
      back: back ?? this.back,
      isMastered: isMastered ?? this.isMastered,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  factory Flashcard.fromMap(Map<String, dynamic> map) {
    return Flashcard(
      id: map['id'] as int?,
      subjectCode: map['subject_code'] as String,
      front: map['front'] as String,
      back: map['back'] as String,
      isMastered: (map['is_mastered'] as int? ?? 0) == 1,
      isCustom: (map['is_custom'] as int? ?? 1) == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'subject_code': subjectCode,
      'front': front,
      'back': back,
      'is_mastered': isMastered ? 1 : 0,
      'is_custom': isCustom ? 1 : 0,
    };
  }
}
