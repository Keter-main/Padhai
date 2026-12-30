/// Represents a legal maxim, doctrine, or statutory glossary entry.
class LegalTerm {
  final String term;
  final String meaning;
  final String category;
  final String application;

  const LegalTerm({
    required this.term,
    required this.meaning,
    required this.category,
    required this.application,
  });
}
