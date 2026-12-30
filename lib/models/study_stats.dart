/// Aggregated study statistics displayed on the Profile dashboard.
class StudyStats {
  final int totalFiles;
  final int totalNotes;
  final int totalEvents;
  final int pomodoroSessionsToday;
  final int totalPomodoroSessions;
  final int completedModules;
  final int totalModules;

  const StudyStats({
    this.totalFiles = 0,
    this.totalNotes = 0,
    this.totalEvents = 0,
    this.pomodoroSessionsToday = 0,
    this.totalPomodoroSessions = 0,
    this.completedModules = 0,
    this.totalModules = 0,
  });

  double get overallProgress =>
      totalModules == 0 ? 0.0 : completedModules / totalModules;
}
