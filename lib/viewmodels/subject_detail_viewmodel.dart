import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:padhai/models/app_notification.dart';
import 'package:padhai/models/landmark_case.dart';
import 'package:padhai/models/study_event.dart';
import 'package:padhai/models/study_file.dart';
import 'package:padhai/models/study_note.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/groq_service.dart';
import 'package:padhai/services/notification_service.dart';
import 'package:padhai/services/ocr_service.dart';
import 'package:padhai/services/pdf_export_service.dart';
import 'package:table_calendar/table_calendar.dart';

/// ViewModel for the Subject Detail screen (Syllabus, Cases, Library, Notes, and Calendar).
class SubjectDetailViewModel extends ChangeNotifier {
  final Subject subject;
  final StudyRepository _repository;
  final GroqService _groqService;
  final OcrService _ocrService;
  final PdfExportService _pdfExportService;
  final NotificationService _notificationService;

  SubjectDetailViewModel({
    required this.subject,
    StudyRepository? repository,
    GroqService? groqService,
    OcrService? ocrService,
    PdfExportService? pdfExportService,
    NotificationService? notificationService,
  }) : _repository = repository ?? StudyRepository(),
       _groqService = groqService ?? GroqService(),
       _ocrService = ocrService ?? OcrService(),
       _pdfExportService = pdfExportService ?? PdfExportService(),
       _notificationService =
           notificationService ?? NotificationService.instance;

  List<StudyFile> _uploadedFiles = [];
  List<StudyNote> _notes = [];
  Set<int> _completedModuleIndices = {};
  Set<String> _bookmarkedCaseIds = {};
  List<StudyEvent> _events = [];
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  bool _isSearching = false;
  String _fileSearchQuery = '';

  List<StudyFile> get uploadedFiles => List.unmodifiable(_uploadedFiles);
  List<StudyNote> get notes => List.unmodifiable(_notes);
  Set<int> get completedModuleIndices =>
      Set.unmodifiable(_completedModuleIndices);
  Set<String> get bookmarkedCaseIds => Set.unmodifiable(_bookmarkedCaseIds);
  List<StudyEvent> get events => List.unmodifiable(_events);
  DateTime get focusedDay => _focusedDay;
  DateTime? get selectedDay => _selectedDay;
  bool get isSearching => _isSearching;
  String get fileSearchQuery => _fileSearchQuery;

  List<LandmarkCase> get subjectCases =>
      _repository.getLandmarkCases(subjectCode: subject.code);

  bool get hasQuizQuestions =>
      _repository.getQuizQuestions(subjectCode: subject.code).isNotEmpty;

  double get progress => subject.modules.isEmpty
      ? 0.0
      : _completedModuleIndices.length / subject.modules.length;

  List<StudyFile> get filteredFiles {
    if (_fileSearchQuery.isEmpty) return uploadedFiles;
    final query = _fileSearchQuery.toLowerCase();
    return _uploadedFiles
        .where((f) => f.filePath.toLowerCase().contains(query))
        .toList();
  }

  List<StudyNote> get filteredNotes {
    if (_fileSearchQuery.isEmpty) return notes;
    final query = _fileSearchQuery.toLowerCase();
    return _notes
        .where(
          (n) =>
              n.title.toLowerCase().contains(query) ||
              n.content.toLowerCase().contains(query),
        )
        .toList();
  }

  Future<void> init() async {
    await _repository.setLastStudied(subject.code);
    await Future.wait([
      loadFiles(),
      loadNotes(),
      loadCompletedModules(),
      loadBookmarkedCases(),
      loadEvents(),
    ]);
  }

  Future<void> loadFiles() async {
    _uploadedFiles = await _repository.getFilesBySubject(subject.code);
    notifyListeners();
  }

  Future<void> loadNotes() async {
    _notes = await _repository.getNotesBySubject(subject.code);
    notifyListeners();
  }

  Future<void> loadCompletedModules() async {
    _completedModuleIndices = await _repository.getCompletedModulesBySubject(
      subject.code,
    );
    notifyListeners();
  }

  Future<void> loadBookmarkedCases() async {
    _bookmarkedCaseIds = await _repository.getBookmarkedCaseIds();
    notifyListeners();
  }

  Future<void> loadEvents() async {
    _events = await _repository.getEvents();
    notifyListeners();
  }

  Future<void> toggleCaseBookmark(String caseId) async {
    final next = !_bookmarkedCaseIds.contains(caseId);
    await _repository.setCaseBookmarked(caseId, next);
    if (next) {
      _bookmarkedCaseIds = {..._bookmarkedCaseIds, caseId};
    } else {
      _bookmarkedCaseIds = {..._bookmarkedCaseIds}..remove(caseId);
    }
    notifyListeners();
  }

  Future<void> toggleModuleCompletion(int moduleIndex) async {
    final nextValue = !_completedModuleIndices.contains(moduleIndex);
    await _repository.setModuleCompleted(
      subjectCode: subject.code,
      moduleIndex: moduleIndex,
      completed: nextValue,
    );
    if (nextValue) {
      _completedModuleIndices = {..._completedModuleIndices, moduleIndex};
    } else {
      _completedModuleIndices = {..._completedModuleIndices}
        ..remove(moduleIndex);
    }
    notifyListeners();
  }

  void toggleSearch() {
    _isSearching = !_isSearching;
    if (!_isSearching) {
      _fileSearchQuery = '';
    }
    notifyListeners();
  }

  void updateFileSearchQuery(String query) {
    _fileSearchQuery = query;
    notifyListeners();
  }

  Future<({bool success, String message})?> uploadPdf() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result == null) return null;

      final pickedFile = result.files.single;
      if (pickedFile.size > 5 * 1024 * 1024) {
        return (
          success: false,
          message: 'PDF too big! Please upload files under 5MB.',
        );
      }

      final path = pickedFile.path;
      if (path == null) {
        return (success: false, message: 'Could not read file path.');
      }

      await _repository.addFile(
        StudyFile(
          subjectCode: subject.code,
          filePath: path,
          summary: '',
          uploadedAt: DateTime.now(),
        ),
      );

      await loadFiles();
      return (success: true, message: 'File uploaded successfully!');
    } catch (e) {
      return (success: false, message: 'Error uploading file: $e');
    }
  }

  Future<String> summarizeFile(
    StudyFile file, {
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && file.hasSummary) {
      return file.summary;
    }

    var text = await _ocrService.extractTextFromPdf(file.filePath);
    if (text.length > 50000) {
      text = '${text.substring(0, 50000)}... [Truncated]';
    }
    final summary = await _groqService.summarizeText(text);

    if (file.id != null && !summary.startsWith('Error:')) {
      await _repository.updateFileSummary(file.id!, summary);
      await loadFiles();
    }
    return summary;
  }

  Future<void> exportSummaryAsPdf(StudyFile file, String summary) async {
    await _pdfExportService.exportAndShare(
      title: 'Summary - ${file.fileName}',
      subtitle: '${subject.title} (${subject.code})',
      content: summary,
    );
  }

  Future<void> deleteFile(int id) async {
    await _repository.deleteFile(id);
    await loadFiles();
  }

  List<StudyEvent> getEventsForDay(DateTime day) {
    return _events.where((e) => isSameDay(e.eventDate, day)).toList();
  }

  void selectDay(DateTime selectedDay, DateTime focusedDay) {
    _selectedDay = selectedDay;
    _focusedDay = focusedDay;
    notifyListeners();
  }

  void updateFocusedDay(DateTime focusedDay) {
    _focusedDay = focusedDay;
  }

  Future<void> addCalendarEvent({
    required String title,
    required DateTime date,
  }) async {
    final trimmedTitle = title.trim();
    await _repository.addEvent(
      StudyEvent(
        title: trimmedTitle,
        description: 'Study session for ${subject.title}',
        eventDate: date,
      ),
    );
    final dateLabel = '${date.day}/${date.month}/${date.year}';
    await _repository.addNotification(
      AppNotification(
        title: 'Event Scheduled: $trimmedTitle',
        body: '${subject.title} • $dateLabel',
        type: 'event',
        createdAt: DateTime.now(),
      ),
    );
    await _notificationService.showNotification(
      id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title: 'Event Saved: $trimmedTitle',
      body: '${subject.title} • $dateLabel',
    );
    await loadEvents();
  }

  Future<void> deleteEvent(int id) async {
    await _repository.deleteEvent(id);
    await loadEvents();
  }
}
