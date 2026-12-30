import 'package:flutter/material.dart';
import 'package:padhai/viewmodels/pomodoro_viewmodel.dart';

class PomodoroView extends StatefulWidget {
  const PomodoroView({super.key});

  @override
  State<PomodoroView> createState() => _PomodoroViewState();
}

class _PomodoroViewState extends State<PomodoroView> {
  final PomodoroViewModel _viewModel = PomodoroViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.addListener(_onViewModelChanged);
    _viewModel.loadTodaySessions();
  }

  void _onViewModelChanged() {
    final message = _viewModel.consumeNotification();
    if (message != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
      );
    }
  }

  @override
  void dispose() {
    _viewModel.removeListener(_onViewModelChanged);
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
        final isStudyPhase = _viewModel.isStudyPhase;

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: colorScheme.primary),
              onPressed: () => Navigator.pop(context),
            ),
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.deepOrange.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.timer,
                    color: Colors.deepOrange,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    'Pomodoro Timer',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - 48).clamp(
                      0.0,
                      double.infinity,
                    ),
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      children: [
                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          alignment: WrapAlignment.center,
                          children: [
                            ChoiceChip(
                              label: const Text('25 / 5 Classic'),
                              selected: _viewModel.studyMinutes == 25,
                              onSelected: _viewModel.isRunning
                                  ? null
                                  : (_) => _viewModel.setPreset(
                                      studyMinutes: 25,
                                      breakMinutes: 5,
                                    ),
                            ),
                            ChoiceChip(
                              label: const Text('50 / 10 Deep Focus'),
                              selected: _viewModel.studyMinutes == 50,
                              onSelected: _viewModel.isRunning
                                  ? null
                                  : (_) => _viewModel.setPreset(
                                      studyMinutes: 50,
                                      breakMinutes: 10,
                                    ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isStudyPhase
                                ? colorScheme.primary.withValues(alpha: 0.1)
                                : Colors.green.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isStudyPhase
                                  ? colorScheme.primary
                                  : Colors.green,
                            ),
                          ),
                          child: Text(
                            isStudyPhase ? '📚 Study Session' : '☕ Break Time',
                            style: TextStyle(
                              color: isStudyPhase
                                  ? colorScheme.primary
                                  : Colors.green,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 220,
                              height: 220,
                              child: CircularProgressIndicator(
                                value: _viewModel.progress,
                                strokeWidth: 12,
                                backgroundColor: colorScheme.surface,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  isStudyPhase
                                      ? colorScheme.secondary
                                      : Colors.green,
                                ),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _viewModel.formattedTime,
                                  style: theme.textTheme.displayMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: colorScheme.primary,
                                      ),
                                ),
                                Text(
                                  isStudyPhase ? 'Focus time' : 'Relax',
                                  style: TextStyle(
                                    color: colorScheme.onSurface.withValues(
                                      alpha: 0.6,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 36),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildSecondaryControlButton(
                              colorScheme: colorScheme,
                              icon: Icons.refresh,
                              onPressed: _viewModel.resetTimer,
                            ),
                            const SizedBox(width: 24),
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    colorScheme.secondary.withValues(
                                      alpha: 0.9,
                                    ),
                                    colorScheme.secondary,
                                  ],
                                ),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: colorScheme.secondary.withValues(
                                      alpha: 0.4,
                                    ),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: IconButton(
                                icon: Icon(
                                  _viewModel.isRunning
                                      ? Icons.pause
                                      : Icons.play_arrow,
                                  color: Colors.white,
                                ),
                                iconSize: 40,
                                onPressed: _viewModel.isRunning
                                    ? _viewModel.pauseTimer
                                    : _viewModel.startTimer,
                              ),
                            ),
                            const SizedBox(width: 24),
                            _buildSecondaryControlButton(
                              colorScheme: colorScheme,
                              icon: Icons.skip_next,
                              onPressed: () => _viewModel.completePhase(),
                            ),
                          ],
                        ),
                        const Spacer(),
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: colorScheme.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: colorScheme.primary.withValues(
                                alpha: 0.12,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.local_fire_department,
                                color: Colors.orange,
                              ),
                              const SizedBox(width: 10),
                              Flexible(
                                child: Text(
                                  '${_viewModel.completedSessions} sessions completed today',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSecondaryControlButton({
    required ColorScheme colorScheme,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
      ),
      child: IconButton(
        icon: Icon(icon, color: colorScheme.primary),
        iconSize: 28,
        onPressed: onPressed,
      ),
    );
  }
}
