/// Represents a multiple-choice practice question for Indian Law subjects.
class QuizQuestion {
  final String id;
  final String subjectCode;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.id,
    required this.subjectCode,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}
