/// Represents a landmark judicial decision relevant to a law subject.
class LandmarkCase {
  final String id;
  final String title;
  final String citation;
  final int year;
  final String subjectCode;
  final String topic;
  final String facts;
  final String held;

  const LandmarkCase({
    required this.id,
    required this.title,
    required this.citation,
    required this.year,
    required this.subjectCode,
    required this.topic,
    required this.facts,
    required this.held,
  });
}
