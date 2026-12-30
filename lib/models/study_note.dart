/// Represents a personal study note associated with a subject.
class StudyNote {
  final int? id;
  final String subjectCode;
  final String title;
  final String content;
  final DateTime updatedAt;

  const StudyNote({
    this.id,
    required this.subjectCode,
    required this.title,
    required this.content,
    required this.updatedAt,
  });

  StudyNote copyWith({
    int? id,
    String? subjectCode,
    String? title,
    String? content,
    DateTime? updatedAt,
  }) {
    return StudyNote(
      id: id ?? this.id,
      subjectCode: subjectCode ?? this.subjectCode,
      title: title ?? this.title,
      content: content ?? this.content,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory StudyNote.fromMap(Map<String, dynamic> map) {
    return StudyNote(
      id: map['id'] as int?,
      subjectCode: map['subject_code'] as String,
      title: map['title'] as String,
      content: (map['content'] as String?) ?? '',
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'subject_code': subjectCode,
      'title': title,
      'content': content,
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
