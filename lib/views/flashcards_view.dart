import 'package:flutter/material.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/viewmodels/flashcards_viewmodel.dart';

class FlashcardsView extends StatefulWidget {
  final Subject? initialSubject;

  const FlashcardsView({super.key, this.initialSubject});

  @override
  State<FlashcardsView> createState() => _FlashcardsViewState();
}

class _FlashcardsViewState extends State<FlashcardsView> {
  final FlashcardsViewModel _viewModel = FlashcardsViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.loadCards(initialSubjectCode: widget.initialSubject?.code);
  }

  @override
  void dispose() {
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
        final cards = _viewModel.filteredCards;
        final current = _viewModel.currentCard;
        final masteryProgress = _viewModel.totalCount == 0
            ? 0.0
            : _viewModel.masteredCount / _viewModel.totalCount;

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
              'Revision Flashcards',
              style: TextStyle(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.shuffle, color: colorScheme.primary),
                tooltip: 'Shuffle Deck',
                onPressed: _viewModel.shuffleCards,
              ),
              IconButton(
                icon: Icon(
                  Icons.add_circle_outline,
                  color: colorScheme.primary,
                ),
                tooltip: 'Add Flashcard',
                onPressed: () => _showAddCardDialog(context),
              ),
            ],
          ),
          body: _viewModel.isLoading
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Filter & Mastery Bar
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: colorScheme.primary.withValues(
                                    alpha: 0.2,
                                  ),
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
                            label: const Text('Needs Review'),
                            selected: _viewModel.needsReviewOnly,
                            onSelected: (_) =>
                                _viewModel.toggleNeedsReviewOnly(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Mastered: ${_viewModel.masteredCount}/${_viewModel.totalCount}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colorScheme.primary,
                            ),
                          ),
                          Text(
                            cards.isEmpty
                                ? '0 / 0'
                                : 'Card ${_viewModel.currentIndex + 1} of ${cards.length}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: masteryProgress,
                          minHeight: 7,
                          backgroundColor: colorScheme.primary.withValues(
                            alpha: 0.1,
                          ),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            colorScheme.secondary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Card Area
                      Expanded(
                        child: current == null
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.style_outlined,
                                      size: 64,
                                      color: colorScheme.primary.withValues(
                                        alpha: 0.3,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      _viewModel.needsReviewOnly
                                          ? 'All cards in this filter are mastered!'
                                          : 'No flashcards yet for this subject.',
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 12),
                                    ElevatedButton.icon(
                                      onPressed: () =>
                                          _showAddCardDialog(context),
                                      icon: const Icon(Icons.add),
                                      label: const Text('Create Flashcard'),
                                    ),
                                  ],
                                ),
                              )
                            : GestureDetector(
                                onTap: _viewModel.flipCard,
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 260),
                                  transitionBuilder: (child, animation) =>
                                      ScaleTransition(
                                        scale: Tween<double>(
                                          begin: 0.94,
                                          end: 1.0,
                                        ).animate(animation),
                                        child: FadeTransition(
                                          opacity: animation,
                                          child: child,
                                        ),
                                      ),
                                  child: _buildFlashcardFace(
                                    key: ValueKey(
                                      '${current.id}_${_viewModel.isFlipped}',
                                    ),
                                    theme: theme,
                                    colorScheme: colorScheme,
                                    subjectCode: current.subjectCode,
                                    isFlipped: _viewModel.isFlipped,
                                    isMastered: current.isMastered,
                                    isCustom: current.isCustom,
                                    text: _viewModel.isFlipped
                                        ? current.back
                                        : current.front,
                                    onDelete:
                                        current.isCustom && current.id != null
                                        ? () =>
                                              _viewModel.deleteCard(current.id!)
                                        : null,
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(height: 20),

                      // Controls
                      if (current != null) ...[
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () =>
                                    _viewModel.markCurrentCard(mastered: false),
                                icon: const Icon(Icons.refresh),
                                label: const Text('Review Again'),
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () =>
                                    _viewModel.markCurrentCard(mastered: true),
                                icon: const Icon(Icons.check_circle_outline),
                                label: const Text('Mastered'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green[700],
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            IconButton(
                              onPressed: _viewModel.previousCard,
                              icon: const Icon(Icons.chevron_left),
                              tooltip: 'Previous',
                            ),
                            Expanded(
                              child: Center(
                                child: TextButton.icon(
                                  onPressed: _viewModel.flipCard,
                                  icon: const Icon(Icons.flip),
                                  label: Text(
                                    _viewModel.isFlipped
                                        ? 'Show Question'
                                        : 'Show Answer',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: _viewModel.nextCard,
                              icon: const Icon(Icons.chevron_right),
                              tooltip: 'Next',
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
        );
      },
    );
  }

  Widget _buildFlashcardFace({
    required Key key,
    required ThemeData theme,
    required ColorScheme colorScheme,
    required String subjectCode,
    required bool isFlipped,
    required bool isMastered,
    required bool isCustom,
    required String text,
    VoidCallback? onDelete,
  }) {
    return Container(
      key: key,
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isFlipped ? colorScheme.primary : colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isFlipped
              ? colorScheme.primary
              : colorScheme.secondary.withValues(alpha: 0.45),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.14),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isFlipped
                      ? Colors.white.withValues(alpha: 0.2)
                      : colorScheme.secondary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  isFlipped
                      ? 'ANSWER • $subjectCode'
                      : 'QUESTION • $subjectCode',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: isFlipped ? Colors.white : colorScheme.primary,
                  ),
                ),
              ),
              const Spacer(),
              if (isMastered)
                Icon(
                  Icons.verified,
                  color: isFlipped ? Colors.lightGreenAccent : Colors.green,
                  size: 20,
                ),
              if (onDelete != null)
                IconButton(
                  icon: Icon(
                    Icons.delete_outline,
                    size: 20,
                    color: isFlipped ? Colors.white70 : colorScheme.error,
                  ),
                  onPressed: onDelete,
                  tooltip: 'Delete custom card',
                ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  style:
                      (isFlipped
                              ? theme.textTheme.titleMedium
                              : theme.textTheme.titleLarge)
                          ?.copyWith(
                            color: isFlipped
                                ? Colors.white
                                : colorScheme.onSurface,
                            height: 1.5,
                            fontWeight: isFlipped
                                ? FontWeight.w500
                                : FontWeight.bold,
                          ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Tap card to flip',
              style: TextStyle(
                fontSize: 12,
                color: isFlipped
                    ? Colors.white70
                    : colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddCardDialog(BuildContext context) {
    final subjects = _viewModel.availableSubjects;
    var selectedCode = _viewModel.selectedSubjectCode ?? subjects.first.code;
    final frontController = TextEditingController();
    final backController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('New Flashcard'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: selectedCode,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Subject'),
                  items: subjects
                      .map(
                        (s) => DropdownMenuItem(
                          value: s.code,
                          child: Text(s.title, overflow: TextOverflow.ellipsis),
                        ),
                      )
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setDialogState(() => selectedCode = val);
                    }
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: frontController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Question / Term',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: backController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Answer / Rule / Case',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (frontController.text.trim().isEmpty ||
                    backController.text.trim().isEmpty) {
                  return;
                }
                await _viewModel.addCustomCard(
                  subjectCode: selectedCode,
                  front: frontController.text,
                  back: backController.text,
                );
                if (dialogContext.mounted) {
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
