import 'package:flutter/material.dart';
import 'package:padhai/models/landmark_case.dart';
import 'package:padhai/models/legal_term.dart';
import 'package:padhai/viewmodels/case_law_viewmodel.dart';
import 'package:padhai/views/chat_view.dart';

class CaseLawView extends StatefulWidget {
  final String? initialSubjectCode;

  const CaseLawView({super.key, this.initialSubjectCode});

  @override
  State<CaseLawView> createState() => _CaseLawViewState();
}

class _CaseLawViewState extends State<CaseLawView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final CaseLawViewModel _viewModel = CaseLawViewModel();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _viewModel.loadBookmarks(initialSubjectCode: widget.initialSubjectCode);
  }

  @override
  void dispose() {
    _tabController.dispose();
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
            title: Text(
              'Cases & Legal Maxims',
              style: TextStyle(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            bottom: TabBar(
              controller: _tabController,
              labelColor: colorScheme.primary,
              indicatorColor: colorScheme.primary,
              tabs: const [
                Tab(text: 'Landmark Cases'),
                Tab(text: 'Legal Maxims'),
              ],
            ),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: TextField(
                  onChanged: _viewModel.updateSearchQuery,
                  decoration: InputDecoration(
                    hintText: 'Search cases, citations, doctrines, maxims...',
                    prefixIcon: Icon(Icons.search, color: colorScheme.primary),
                  ),
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildCasesTab(theme, colorScheme),
                    _buildTermsTab(theme, colorScheme),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCasesTab(ThemeData theme, ColorScheme colorScheme) {
    final cases = _viewModel.filteredCases;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: colorScheme.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String?>(
                      value: _viewModel.selectedSubjectCode,
                      isExpanded: true,
                      items: [
                        const DropdownMenuItem<String?>(
                          value: null,
                          child: Text('All Subjects'),
                        ),
                        ..._viewModel.availableSubjects.map(
                          (s) => DropdownMenuItem<String?>(
                            value: s.code,
                            child: Text(
                              s.title,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                      onChanged: _viewModel.selectSubject,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              FilterChip(
                label: const Text('Saved'),
                selected: _viewModel.bookmarkedOnly,
                onSelected: (_) => _viewModel.toggleBookmarkedOnly(),
              ),
            ],
          ),
        ),
        Expanded(
          child: cases.isEmpty
              ? const Center(child: Text('No matching cases found.'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: cases.length,
                  itemBuilder: (context, index) =>
                      _buildCaseCard(context, theme, colorScheme, cases[index]),
                ),
        ),
      ],
    );
  }

  Widget _buildCaseCard(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    LandmarkCase item,
  ) {
    final isSaved = _viewModel.isBookmarked(item.id);
    final subject = _viewModel.findSubjectForCase(item);

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        title: Text(
          item.title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.primary,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '${item.citation} • ${item.topic}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.secondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        trailing: IconButton(
          icon: Icon(
            isSaved ? Icons.bookmark : Icons.bookmark_border,
            color: isSaved ? colorScheme.secondary : colorScheme.primary,
          ),
          onPressed: () => _viewModel.toggleBookmark(item.id),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (subject != null) ...[
                  Chip(
                    label: Text(
                      subject.title,
                      style: const TextStyle(fontSize: 11),
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                  const SizedBox(height: 8),
                ],
                const Text(
                  'Facts',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(item.facts, style: const TextStyle(height: 1.4)),
                const SizedBox(height: 10),
                const Text(
                  'Held / Ratio Decidendi',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(item.held, style: const TextStyle(height: 1.4)),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatView(
                            initialSubject: subject,
                            initialPrompt:
                                'Explain the landmark case ${item.title} (${item.citation}) and its significance for exams.',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.auto_awesome, size: 18),
                    label: const Text('Ask AI about this case'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsTab(ThemeData theme, ColorScheme colorScheme) {
    final terms = _viewModel.filteredTerms;
    if (terms.isEmpty) {
      return const Center(child: Text('No matching legal maxims found.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: terms.length,
      itemBuilder: (context, index) =>
          _buildTermCard(theme, colorScheme, terms[index]),
    );
  }

  Widget _buildTermCard(
    ThemeData theme,
    ColorScheme colorScheme,
    LegalTerm term,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    term.term,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.secondary.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    term.category,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              term.meaning,
              style: const TextStyle(fontWeight: FontWeight.w500, height: 1.4),
            ),
            const SizedBox(height: 6),
            Text(
              'Indian Law Application: ${term.application}',
              style: TextStyle(
                fontSize: 13,
                color: colorScheme.onSurface.withValues(alpha: 0.72),
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
