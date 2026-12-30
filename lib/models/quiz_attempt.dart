/// Represents a completed MCQ practice quiz attempt stored in SQLite.
class QuizAttempt {
  final int? id;
  final String subjectCode;
  final String subjectTitle;
  final int score;
  final int totalQuestions;
  final DateTime attemptedAt;

  const QuizAttempt({
    this.id,
    required this.subjectCode,
    required this.subjectTitle,
    required this.score,
    required this.totalQuestions,
    required this.attemptedAt,
  });

  double get percentage =>
      totalQuestions == 0 ? 0.0 : (score / totalQuestions) * 100;

  factory QuizAttempt.fromMap(Map<String, dynamic> map) {
    return QuizAttempt(
      id: map['id'] as int?,
      subjectCode: map['subject_code'] as String,
      subjectTitle: map['subject_title'] as String,
      score: map['score'] as int,
      totalQuestions: map['total_questions'] as int,
      attemptedAt: DateTime.parse(map['attempted_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'subject_code': subjectCode,
      'subject_title': subjectTitle,
      'score': score,
      'total_questions': totalQuestions,
      'attempted_at': attemptedAt.toIso8601String(),
    };
  }
}
