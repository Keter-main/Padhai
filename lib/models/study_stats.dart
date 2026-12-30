/// Aggregated study statistics displayed on the Profile dashboard.
class StudyStats {
  final int totalFiles;
  final int totalNotes;
  final int totalEvents;
  final int pomodoroSessionsToday;
  final int totalPomodoroSessions;
  final int completedModules;
  final int totalModules;
  final int quizAttemptsCount;
  final double averageQuizScorePercent;
  final int masteredFlashcards;
  final int totalFlashcards;
  final int studyStreakDays;

  const StudyStats({
    this.totalFiles = 0,
    this.totalNotes = 0,
    this.totalEvents = 0,
    this.pomodoroSessionsToday = 0,
    this.totalPomodoroSessions = 0,
    this.completedModules = 0,
    this.totalModules = 0,
    this.quizAttemptsCount = 0,
    this.averageQuizScorePercent = 0.0,
    this.masteredFlashcards = 0,
    this.totalFlashcards = 0,
    this.studyStreakDays = 0,
  });

  double get overallProgress =>
      totalModules == 0 ? 0.0 : completedModules / totalModules;
}
