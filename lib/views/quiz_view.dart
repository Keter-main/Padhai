import 'package:flutter/material.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/viewmodels/quiz_viewmodel.dart';

class QuizView extends StatefulWidget {
  final Subject? initialSubject;

  const QuizView({super.key, this.initialSubject});

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  final QuizViewModel _viewModel = QuizViewModel();

  @override
  void initState() {
    super.initState();
    if (widget.initialSubject != null) {
      _viewModel.selectSubjectFilter(widget.initialSubject!.code);
    }
    _viewModel.loadAttempts();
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
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: colorScheme.primary),
              onPressed: () => _viewModel.isQuizActive
                  ? _viewModel.exitQuiz()
                  : Navigator.pop(context),
            ),
            title: Text(
              _viewModel.isQuizActive ? 'MCQ Practice' : 'Practice Quizzes',
              style: TextStyle(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: _viewModel.isQuizActive
              ? _buildQuizBody(theme, colorScheme)
              : _buildLobby(theme, colorScheme),
        );
      },
    );
  }

  Widget _buildLobby(ThemeData theme, ColorScheme colorScheme) {
    final subjects = _viewModel.availableSubjects;
    final attempts = _viewModel.recentAttempts;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo.withValues(alpha: 0.9), Colors.indigo],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(Icons.fact_check, color: Colors.white, size: 36),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Law MCQ Practice',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Offline question bank with statutory & case explanations',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Choose Subject',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(14),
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
                    child: Text('All Subjects (Mixed Practice)'),
                  ),
                  ...subjects.map(
                    (s) => DropdownMenuItem<String?>(
                      value: s.code,
                      child: Text(s.title, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                ],
                onChanged: _viewModel.selectSubjectFilter,
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _viewModel.startQuiz(),
              icon: const Icon(Icons.play_arrow),
              label: const Text('Start Practice Quiz'),
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'Recent Quiz Attempts',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          if (attempts.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'No quiz attempts yet. Start your first practice quiz above!',
                  style: TextStyle(
                    color: colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ),
            )
          else
            ...attempts.map((attempt) {
              final percent = attempt.percentage.round();
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: percent >= 70
                        ? Colors.green.withValues(alpha: 0.15)
                        : Colors.orange.withValues(alpha: 0.15),
                    child: Text(
                      '$percent%',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: percent >= 70
                            ? Colors.green[800]
                            : Colors.orange[800],
                      ),
                    ),
                  ),
                  title: Text(
                    attempt.subjectTitle,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Score: ${attempt.score}/${attempt.totalQuestions} • ${attempt.attemptedAt.day}/${attempt.attemptedAt.month}/${attempt.attemptedAt.year}',
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _buildQuizBody(ThemeData theme, ColorScheme colorScheme) {
    final question = _viewModel.currentQuestion;
    if (question == null) return const SizedBox.shrink();

    final questions = _viewModel.activeQuestions;
    final currentIndex = _viewModel.currentIndex;
    final selectedOption = _viewModel.selectedAnswers[currentIndex];
    final isSubmitted = _viewModel.isSubmitted;

    return Column(
      children: [
        if (isSubmitted)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.secondary.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: colorScheme.secondary),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Score: ${_viewModel.score} / ${questions.length}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                      const Text('Review explanations below'),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () => _viewModel.startQuiz(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${currentIndex + 1} of ${questions.length}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                  Text(
                    'Answered: ${_viewModel.answeredCount}/${questions.length}',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: (currentIndex + 1) / questions.length,
                minHeight: 6,
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question.question,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 20),
                ...question.options.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final optionText = entry.value;
                  final isSelected = selectedOption == idx;
                  final isCorrect = question.correctIndex == idx;

                  Color borderColor = colorScheme.primary.withValues(
                    alpha: 0.2,
                  );
                  Color fillColor = colorScheme.surface;

                  if (isSubmitted) {
                    if (isCorrect) {
                      borderColor = Colors.green;
                      fillColor = Colors.green.withValues(alpha: 0.12);
                    } else if (isSelected && !isCorrect) {
                      borderColor = colorScheme.error;
                      fillColor = colorScheme.error.withValues(alpha: 0.1);
                    }
                  } else if (isSelected) {
                    borderColor = colorScheme.primary;
                    fillColor = colorScheme.primary.withValues(alpha: 0.1);
                  }

                  return GestureDetector(
                    onTap: () => _viewModel.selectOption(idx),
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: fillColor,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: borderColor, width: 1.5),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 14,
                            backgroundColor: isSelected
                                ? colorScheme.primary
                                : colorScheme.primary.withValues(alpha: 0.12),
                            child: Text(
                              String.fromCharCode(65 + idx),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: isSelected
                                    ? Colors.white
                                    : colorScheme.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(optionText)),
                        ],
                      ),
                    ),
                  );
                }),
                if (isSubmitted) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: colorScheme.secondary.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Explanation',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(question.explanation),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              if (currentIndex > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: _viewModel.previousQuestion,
                    child: const Text('Previous'),
                  ),
                ),
              if (currentIndex > 0) const SizedBox(width: 12),
              if (currentIndex + 1 < questions.length)
                Expanded(
                  child: ElevatedButton(
                    onPressed: _viewModel.nextQuestion,
                    child: const Text('Next'),
                  ),
                )
              else if (!isSubmitted)
                Expanded(
                  child: ElevatedButton(
                    onPressed: _viewModel.submitQuiz,
                    child: const Text('Submit Quiz'),
                  ),
                )
              else
                Expanded(
                  child: ElevatedButton(
                    onPressed: _viewModel.exitQuiz,
                    child: const Text('Finish Review'),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
