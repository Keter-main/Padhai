import 'package:flutter/foundation.dart';
import 'package:padhai/models/study_note.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/pdf_export_service.dart';

/// ViewModel for managing personal study notes within a subject.
class NotesViewModel extends ChangeNotifier {
  final Subject subject;
  final StudyRepository _repository;
  final PdfExportService _pdfExportService;

  NotesViewModel({
    required this.subject,
    StudyRepository? repository,
    PdfExportService? pdfExportService,
  }) : _repository = repository ?? StudyRepository(),
       _pdfExportService = pdfExportService ?? PdfExportService();

  List<StudyNote> _notes = [];
  String _searchQuery = '';
  bool _isLoading = false;

  List<StudyNote> get notes => List.unmodifiable(_notes);
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;

  List<StudyNote> get filteredNotes {
    if (_searchQuery.isEmpty) return notes;
    final query = _searchQuery.toLowerCase();
    return _notes
        .where(
          (n) =>
              n.title.toLowerCase().contains(query) ||
              n.content.toLowerCase().contains(query),
        )
        .toList();
  }

  Future<void> loadNotes() async {
    _isLoading = true;
    notifyListeners();
    try {
      _notes = await _repository.getNotesBySubject(subject.code);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> saveNote({
    int? id,
    required String title,
    required String content,
  }) async {
    final trimmedTitle = title.trim().isEmpty ? 'Untitled Note' : title.trim();
    final note = StudyNote(
      id: id,
      subjectCode: subject.code,
      title: trimmedTitle,
      content: content.trim(),
      updatedAt: DateTime.now(),
    );

    if (id == null) {
      await _repository.addNote(note);
    } else {
      await _repository.updateNote(note);
    }
    await loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await _repository.deleteNote(id);
    await loadNotes();
  }

  Future<void> exportNoteAsPdf(StudyNote note) async {
    await _pdfExportService.exportAndShare(
      title: note.title,
      subtitle: '${subject.title} (${subject.code})',
      content: note.content,
    );
  }
}
