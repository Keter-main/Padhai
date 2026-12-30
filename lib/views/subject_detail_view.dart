import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:open_filex/open_filex.dart';
import 'package:padhai/models/study_file.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/viewmodels/subject_detail_viewmodel.dart';
import 'package:padhai/views/case_law_view.dart';
import 'package:padhai/views/chat_view.dart';
import 'package:padhai/views/flashcards_view.dart';
import 'package:padhai/views/notes_view.dart';
import 'package:padhai/views/quiz_view.dart';
import 'package:padhai/views/widgets/markdown_styles.dart';
import 'package:table_calendar/table_calendar.dart';

class SubjectDetailView extends StatefulWidget {
  final Subject subject;

  const SubjectDetailView({super.key, required this.subject});

  @override
  State<SubjectDetailView> createState() => _SubjectDetailViewState();
}

class _SubjectDetailViewState extends State<SubjectDetailView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final SubjectDetailViewModel _viewModel;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _viewModel = SubjectDetailViewModel(subject: widget.subject)..init();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: colorScheme.primary),
              onPressed: () => Navigator.pop(context),
            ),
            title: _viewModel.isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: 'Search files & notes...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.grey),
                    ),
                    style: const TextStyle(color: Colors.black87),
                    onChanged: _viewModel.updateFileSearchQuery,
                  )
                : Text(
                    widget.subject.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
            bottom: TabBar(
              controller: _tabController,
              labelColor: theme.primaryColor,
              unselectedLabelColor: colorScheme.onSurface.withValues(
                alpha: 0.5,
              ),
              indicatorColor: colorScheme.primary,
              tabs: const [
                Tab(text: 'Syllabus'),
                Tab(text: 'Cases & Acts'),
                Tab(text: 'Library'),
              ],
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _viewModel.isSearching ? Icons.close : Icons.search,
                  color: colorScheme.primary,
                ),
                onPressed: () {
                  if (_viewModel.isSearching) {
                    _searchController.clear();
                  }
                  _viewModel.toggleSearch();
                },
              ),
              if (!_viewModel.isSearching)
                IconButton(
                  icon: Icon(Icons.calendar_month, color: colorScheme.primary),
                  onPressed: _showCalendarModal,
                ),
            ],
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              _buildSyllabusTab(),
              _buildCasesAndSectionsTab(),
              _buildLibraryTab(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSyllabusTab() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final completedSet = _viewModel.completedModuleIndices;
    final progressPercent = (_viewModel.progress * 100).round();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${widget.subject.code} • ${widget.subject.semester}',
                  style: TextStyle(
                    color: colorScheme.secondary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Objectives',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.subject.objectives,
                  style: const TextStyle(fontSize: 14, height: 1.4),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Progress: ${completedSet.length}/${widget.subject.modules.length} modules',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.primary,
                      ),
                    ),
                    Text(
                      '$progressPercent%',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: _viewModel.progress,
                    minHeight: 8,
                    backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      widget.subject.color,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        FlashcardsView(initialSubject: widget.subject),
                  ),
                ),
                icon: const Icon(Icons.style, size: 18),
                label: const Text('Flashcards'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizView(
                      initialSubject: _viewModel.hasQuizQuestions
                          ? widget.subject
                          : null,
                    ),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                ),
                icon: const Icon(Icons.fact_check, size: 18),
                label: const Text(
                  'Practice Quiz',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Text(
          'Modules',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 10),
        ...widget.subject.modules.asMap().entries.map((entry) {
          final index = entry.key;
          final module = entry.value;
          final isCompleted = completedSet.contains(index);

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              leading: Checkbox(
                value: isCompleted,
                activeColor: colorScheme.primary,
                onChanged: (_) => _viewModel.toggleModuleCompletion(index),
              ),
              title: Text(
                module.title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  decoration: isCompleted ? TextDecoration.lineThrough : null,
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(
                    module.content,
                    style: TextStyle(color: Colors.grey[800], height: 1.5),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 20),
        if (widget.subject.recommendedReadings.isNotEmpty) ...[
          const Text(
            'Recommended Readings',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 10),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.subject.recommendedReadings
                    .map(
                      (reading) => Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.book,
                              size: 16,
                              color: Colors.brown,
                            ),
                            const SizedBox(width: 8),
                            Expanded(child: Text(reading)),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCasesAndSectionsTab() {
    final colorScheme = Theme.of(context).colorScheme;
    final keySections = widget.subject.keySections;
    final cases = _viewModel.subjectCases;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        if (keySections.isNotEmpty) ...[
          const Text(
            'Key Statutory Sections & Doctrines',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: keySections
                    .map(
                      (sec) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.bookmark_added_outlined,
                              size: 18,
                              color: colorScheme.secondary,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                sec,
                                style: const TextStyle(height: 1.4),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 22),
        ],
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Landmark Cases',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      CaseLawView(initialSubjectCode: widget.subject.code),
                ),
              ),
              child: const Text('View All & Maxims'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (cases.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Use "View All & Maxims" or Ask AI to explore cases for this subject.',
              ),
            ),
          )
        else
          ...cases.map((item) {
            final isSaved = _viewModel.bookmarkedCaseIds.contains(item.id);
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ExpansionTile(
                title: Text(
                  item.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  '${item.citation} • ${item.topic}',
                  style: TextStyle(color: colorScheme.secondary, fontSize: 12),
                ),
                trailing: IconButton(
                  icon: Icon(
                    isSaved ? Icons.bookmark : Icons.bookmark_border,
                    color: isSaved
                        ? colorScheme.secondary
                        : colorScheme.primary,
                  ),
                  onPressed: () => _viewModel.toggleCaseBookmark(item.id),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Facts',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(item.facts, style: const TextStyle(height: 1.4)),
                        const SizedBox(height: 8),
                        const Text(
                          'Held',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(item.held, style: const TextStyle(height: 1.4)),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildLibraryTab() {
    final files = _viewModel.filteredFiles;
    final notes = _viewModel.filteredNotes;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            _buildLibraryTile(
              icon: Icons.school,
              title: 'College PDF',
              color: Colors.blueAccent,
              onTap: _uploadPdf,
            ),
            const SizedBox(width: 12),
            _buildLibraryTile(
              icon: Icons.edit_note,
              title: 'My Notes',
              color: Colors.orangeAccent,
              onTap: _openNotes,
            ),
            const SizedBox(width: 12),
            _buildLibraryTile(
              icon: Icons.chat_bubble,
              title: 'Ask AI',
              color: Colors.purpleAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ChatView(initialSubject: widget.subject),
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Personal Notes',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            TextButton(
              onPressed: _openNotes,
              child: Text('Manage (${notes.length})'),
            ),
          ],
        ),
        if (notes.isEmpty)
          Card(
            child: ListTile(
              leading: const Icon(Icons.note_add_outlined),
              title: const Text('No personal notes yet'),
              subtitle: const Text(
                'Tap My Notes to create case briefs & notes',
              ),
              onTap: _openNotes,
            ),
          )
        else
          ...notes
              .take(3)
              .map(
                (note) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const Icon(
                      Icons.description_outlined,
                      color: Colors.orangeAccent,
                    ),
                    title: Text(
                      note.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      note.content.isEmpty ? 'Empty note' : note.content,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: _openNotes,
                  ),
                ),
              ),
        const SizedBox(height: 24),
        const Text(
          'Uploaded Materials',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        if (_viewModel.uploadedFiles.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.folder_open, size: 50, color: Colors.grey[400]),
                  const SizedBox(height: 10),
                  Text(
                    'No files yet',
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                ],
              ),
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: files.length,
            itemBuilder: (context, index) => _buildFileCard(files[index]),
          ),
      ],
    );
  }

  Widget _buildFileCard(StudyFile file) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.red[50],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.picture_as_pdf, color: Colors.redAccent),
        ),
        title: Text(
          file.fileName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          file.hasSummary
              ? 'Summary saved (tap wand to view)'
              : 'Tap magic wand to summarize',
        ),
        onTap: () => _openFile(file),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                Icons.auto_awesome,
                color: file.hasSummary ? Colors.amber[800] : Colors.deepPurple,
              ),
              onPressed: () => _summarizeFile(file),
              tooltip: file.hasSummary ? 'View Summary' : 'Summarize',
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.grey),
              onPressed: () => _confirmDeleteFile(file),
              tooltip: 'Delete',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLibraryTile({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 100,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: colorScheme.primary.withValues(alpha: 0.2),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openNotes() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NotesView(subject: widget.subject)),
    );
    _viewModel.loadNotes();
  }

  Future<void> _openFile(StudyFile file) async {
    final result = await OpenFilex.open(file.filePath);
    if (result.type != ResultType.done && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open file: ${result.message}')),
      );
    }
  }

  Future<void> _confirmDeleteFile(StudyFile file) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete File?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true && file.id != null) {
      await _viewModel.deleteFile(file.id!);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('File deleted')));
      }
    }
  }

  Future<void> _uploadPdf() async {
    final outcome = await _viewModel.uploadPdf();
    if (outcome != null && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(outcome.message)));
    }
  }

  Future<void> _summarizeFile(
    StudyFile file, {
    bool forceRefresh = false,
  }) async {
    if (forceRefresh || !file.hasSummary) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Extracting text and summarizing... please wait.'),
        ),
      );
    }

    try {
      final summary = await _viewModel.summarizeFile(
        file,
        forceRefresh: forceRefresh,
      );
      if (!mounted) return;

      showDialog(
        context: context,
        builder: (ctx) {
          final colorScheme = Theme.of(context).colorScheme;
          return AlertDialog(
            title: Row(
              children: [
                Icon(Icons.auto_awesome, color: colorScheme.secondary),
                const SizedBox(width: 10),
                const Expanded(child: Text('AI Summary')),
              ],
            ),
            content: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: MarkdownBody(
                  data: summary,
                  styleSheet: buildLawMarkdownStyleSheet(
                    colorScheme,
                    h1Size: 18,
                    h2Size: 16,
                    h3Size: 14,
                  ),
                ),
              ),
            ),
            actions: [
              TextButton.icon(
                onPressed: () {
                  Navigator.pop(ctx);
                  _summarizeFile(file, forceRefresh: true);
                },
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Regenerate'),
              ),
              TextButton.icon(
                onPressed: () async {
                  try {
                    await _viewModel.exportSummaryAsPdf(file, summary);
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('PDF export failed: $e')),
                      );
                    }
                  }
                },
                icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                label: const Text('PDF'),
              ),
              TextButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: summary));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Summary copied!'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                icon: const Icon(Icons.copy, size: 18),
                label: const Text('Copy'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Close'),
              ),
            ],
          );
        },
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  void _showCalendarModal() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (modalContext) => ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          final selectedDay = _viewModel.selectedDay;
          final dayEvents = selectedDay != null
              ? _viewModel.getEventsForDay(selectedDay)
              : const [];

          return Container(
            height: MediaQuery.of(context).size.height * 0.8,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Study Calendar',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        TableCalendar(
                          firstDay: DateTime.utc(2025, 1, 1),
                          lastDay: DateTime.utc(2030, 12, 31),
                          focusedDay: _viewModel.focusedDay,
                          selectedDayPredicate: (day) =>
                              isSameDay(selectedDay, day),
                          eventLoader: _viewModel.getEventsForDay,
                          calendarFormat: CalendarFormat.month,
                          startingDayOfWeek: StartingDayOfWeek.monday,
                          onDaySelected: _viewModel.selectDay,
                          onPageChanged: _viewModel.updateFocusedDay,
                        ),
                        if (selectedDay != null) ...[
                          const Divider(),
                          Row(
                            children: [
                              Text(
                                'Events for ${selectedDay.day}/${selectedDay.month}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.primary,
                                ),
                              ),
                              const Spacer(),
                              TextButton.icon(
                                onPressed: () =>
                                    _showAddEventDialog(context, selectedDay),
                                icon: const Icon(Icons.add, size: 18),
                                label: const Text('Add'),
                              ),
                            ],
                          ),
                          if (dayEvents.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(16),
                              child: Text('No events for this day'),
                            )
                          else
                            ...dayEvents.map(
                              (event) => Card(
                                child: ListTile(
                                  leading: Icon(
                                    Icons.event,
                                    color: colorScheme.secondary,
                                  ),
                                  title: Text(event.title),
                                  subtitle: Text(event.description),
                                  trailing: IconButton(
                                    icon: Icon(
                                      Icons.delete_outline,
                                      color: colorScheme.error,
                                    ),
                                    onPressed: () {
                                      if (event.id != null) {
                                        _viewModel.deleteEvent(event.id!);
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showAddEventDialog(BuildContext sheetContext, DateTime date) {
    final titleController = TextEditingController();
    showDialog(
      context: sheetContext,
      builder: (dialogContext) => AlertDialog(
        title: Text('Add Event for ${date.day}/${date.month}'),
        content: TextField(
          controller: titleController,
          decoration: const InputDecoration(hintText: 'Exam, Submission, etc.'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (titleController.text.isNotEmpty) {
                await _viewModel.addCalendarEvent(
                  title: titleController.text,
                  date: date,
                );
                if (dialogContext.mounted) {
                  Navigator.pop(dialogContext);
                }
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Event saved! Notification sent.'),
                    ),
                  );
                }
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
