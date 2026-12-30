import 'package:flutter/material.dart';
import 'package:padhai/views/case_law_view.dart';
import 'package:padhai/views/exam_guide_view.dart';
import 'package:padhai/views/flashcards_view.dart';
import 'package:padhai/views/mock_test_view.dart';
import 'package:padhai/views/pomodoro_view.dart';
import 'package:padhai/views/quiz_view.dart';

/// Quick-access hub for revision tools, practice tests, and focus utilities.
class QuickView extends StatelessWidget {
  final VoidCallback? onToolReturn;

  const QuickView({super.key, this.onToolReturn});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final tools = [
      _QuickTool(
        title: 'Revision Flashcards',
        subtitle: 'Active recall cards & custom decks',
        icon: Icons.style,
        color: Colors.purple,
        onTap: () => _open(context, const FlashcardsView()),
      ),
      _QuickTool(
        title: 'Practice MCQ Quiz',
        subtitle: 'Timed & untimed law questions',
        icon: Icons.fact_check,
        color: Colors.indigo,
        onTap: () => _open(context, const QuizView()),
      ),
      _QuickTool(
        title: 'Cases & Maxims',
        subtitle: 'Landmark judgments & legal terms',
        icon: Icons.gavel,
        color: colorScheme.primary,
        onTap: () => _open(context, const CaseLawView()),
      ),
      _QuickTool(
        title: 'Exam Guide',
        subtitle: 'Day-by-day AI study planner',
        icon: Icons.quiz,
        color: colorScheme.secondary,
        onTap: () => _open(context, const ExamGuideView()),
      ),
      _QuickTool(
        title: 'Mock Tests',
        subtitle: 'Generate university-style papers',
        icon: Icons.assignment,
        color: Colors.teal,
        onTap: () => _open(context, const MockTestView()),
      ),
      _QuickTool(
        title: 'Pomodoro Timer',
        subtitle: 'Focused 25/5 or 50/10 sessions',
        icon: Icons.timer,
        color: Colors.deepOrange,
        onTap: () => _open(context, const PomodoroView()),
      ),
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: colorScheme.secondary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.bolt, color: colorScheme.secondary, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Quick Tools',
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: tools.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final tool = tools[index];
            return Material(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: tool.onTap,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: colorScheme.primary.withValues(alpha: 0.12),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: tool.color.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(tool.icon, color: tool.color, size: 24),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tool.title,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              tool.subtitle,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.65,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: colorScheme.primary.withValues(alpha: 0.6),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context, Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    onToolReturn?.call();
  }
}

class _QuickTool {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuickTool({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
