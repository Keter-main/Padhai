import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// SQLite persistence helper for files, notes, events, progress, flashcards, quizzes, bookmarks, profile, and settings.
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('lawstudy.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return openDatabase(
      path,
      version: 3,
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';

    await db.execute('''
CREATE TABLE IF NOT EXISTS files (
  id $idType,
  subject_code $textType,
  file_path $textType,
  summary TEXT,
  uploaded_at $textType
)
''');

    await db.execute('''
CREATE TABLE IF NOT EXISTS events (
  id $idType,
  title $textType,
  description $textType,
  event_date $textType
)
''');

    await _ensureExtendedTables(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    await _ensureExtendedTables(db);
  }

  Future<void> _ensureExtendedTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS last_studied (
        id INTEGER PRIMARY KEY,
        subject_code TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        subject_code TEXT NOT NULL,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS completed_modules (
        subject_code TEXT NOT NULL,
        module_index INTEGER NOT NULL,
        completed_at TEXT NOT NULL,
        PRIMARY KEY (subject_code, module_index)
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS pomodoro_sessions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        completed_at TEXT NOT NULL,
        duration_minutes INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS user_profile (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        semester TEXT NOT NULL,
        college TEXT NOT NULL,
        target_exam TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS app_settings (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS notifications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        type TEXT NOT NULL,
        created_at TEXT NOT NULL,
        is_read INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS flashcards (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        subject_code TEXT NOT NULL,
        front TEXT NOT NULL,
        back TEXT NOT NULL,
        is_mastered INTEGER NOT NULL DEFAULT 0,
        is_custom INTEGER NOT NULL DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS quiz_attempts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        subject_code TEXT NOT NULL,
        subject_title TEXT NOT NULL,
        score INTEGER NOT NULL,
        total_questions INTEGER NOT NULL,
        attempted_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS bookmarked_cases (
        case_id TEXT PRIMARY KEY,
        bookmarked_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS study_activity (
        activity_date TEXT PRIMARY KEY
      )
    ''');
  }

  // --- Files ---

  Future<int> insertFile(Map<String, dynamic> row) async {
    final db = await instance.database;
    return db.insert('files', row);
  }

  Future<List<Map<String, dynamic>>> getFilesBySubject(
    String subjectCode,
  ) async {
    final db = await instance.database;
    return db.query(
      'files',
      where: 'subject_code = ?',
      whereArgs: [subjectCode],
      orderBy: 'uploaded_at DESC',
    );
  }

  Future<int> updateFileSummary(int id, String summary) async {
    final db = await instance.database;
    return db.update(
      'files',
      {'summary': summary},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> getFilesCount() async {
    final db = await instance.database;
    final result = await db.rawQuery('SELECT COUNT(*) AS count FROM files');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> deleteFile(int id) async {
    final db = await instance.database;
    return db.delete('files', where: 'id = ?', whereArgs: [id]);
  }

  // --- Events ---

  Future<int> insertEvent(Map<String, dynamic> row) async {
    final db = await instance.database;
    return db.insert('events', row);
  }

  Future<List<Map<String, dynamic>>> getEvents() async {
    final db = await instance.database;
    return db.query('events', orderBy: 'event_date ASC');
  }

  Future<int> getEventsCount() async {
    final db = await instance.database;
    final result = await db.rawQuery('SELECT COUNT(*) AS count FROM events');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> deleteEvent(int id) async {
    final db = await instance.database;
    return db.delete('events', where: 'id = ?', whereArgs: [id]);
  }

  // --- Last Studied ---

  Future<void> setLastStudied(String subjectCode) async {
    final db = await instance.database;
    await _ensureExtendedTables(db);
    await db.delete('last_studied');
    await db.insert('last_studied', {
      'subject_code': subjectCode,
      'updated_at': DateTime.now().toIso8601String(),
    });
  }

  Future<String?> getLastStudied() async {
    final db = await instance.database;
    try {
      await _ensureExtendedTables(db);
      final result = await db.query('last_studied', limit: 1);
      if (result.isNotEmpty) {
        return result.first['subject_code'] as String?;
      }
    } catch (_) {
      // Table might not exist yet
    }
    return null;
  }

  // --- Personal Notes ---

  Future<int> insertNote(Map<String, dynamic> row) async {
    final db = await instance.database;
    return db.insert('notes', row);
  }

  Future<int> updateNote(int id, Map<String, dynamic> row) async {
    final db = await instance.database;
    return db.update('notes', row, where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getNotesBySubject(
    String subjectCode,
  ) async {
    final db = await instance.database;
    return db.query(
      'notes',
      where: 'subject_code = ?',
      whereArgs: [subjectCode],
      orderBy: 'updated_at DESC',
    );
  }

  Future<List<Map<String, dynamic>>> getRecentNotes({int limit = 5}) async {
    final db = await instance.database;
    return db.query(
      'notes',
      orderBy: 'updated_at DESC',
      limit: limit,
    );
  }

  Future<List<Map<String, dynamic>>> getRecentNotes({int limit = 5}) async {
    final db = await instance.database;
    return db.query('notes', orderBy: 'updated_at DESC', limit: limit);
  }

  Future<int> getNotesCount() async {
    final db = await instance.database;
    final result = await db.rawQuery('SELECT COUNT(*) AS count FROM notes');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> deleteNote(int id) async {
    final db = await instance.database;
    return db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }

  // --- Completed Modules ---

  Future<Set<int>> getCompletedModulesBySubject(String subjectCode) async {
    final db = await instance.database;
    final rows = await db.query(
      'completed_modules',
      columns: ['module_index'],
      where: 'subject_code = ?',
      whereArgs: [subjectCode],
    );
    return rows.map((r) => r['module_index'] as int).toSet();
  }

  Future<Map<String, Set<int>>> getAllCompletedModules() async {
    final db = await instance.database;
    final rows = await db.query('completed_modules');
    final map = <String, Set<int>>{};
    for (final row in rows) {
      final code = row['subject_code'] as String;
      final index = row['module_index'] as int;
      map.putIfAbsent(code, () => <int>{}).add(index);
    }
    return map;
  }

  Future<void> setModuleCompleted(
    String subjectCode,
    int moduleIndex,
    bool completed,
  ) async {
    final db = await instance.database;
    if (completed) {
      await db.insert('completed_modules', {
        'subject_code': subjectCode,
        'module_index': moduleIndex,
        'completed_at': DateTime.now().toIso8601String(),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    } else {
      await db.delete(
        'completed_modules',
        where: 'subject_code = ? AND module_index = ?',
        whereArgs: [subjectCode, moduleIndex],
      );
    }
  }

  // --- Pomodoro Sessions ---

  Future<int> insertPomodoroSession(int durationMinutes) async {
    final db = await instance.database;
    return db.insert('pomodoro_sessions', {
      'completed_at': DateTime.now().toIso8601String(),
      'duration_minutes': durationMinutes,
    });
  }

  Future<int> getTodayPomodoroCount() async {
    final db = await instance.database;
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day).toIso8601String();
    final result = await db.rawQuery(
      'SELECT COUNT(*) AS count FROM pomodoro_sessions WHERE completed_at >= ?',
      [startOfDay],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getTotalPomodoroCount() async {
    final db = await instance.database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) AS count FROM pomodoro_sessions',
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  // --- Flashcards ---

  Future<int> insertFlashcard(Map<String, dynamic> row) async {
    final db = await instance.database;
    return db.insert('flashcards', row);
  }

  Future<List<Map<String, dynamic>>> getFlashcards({
    String? subjectCode,
  }) async {
    final db = await instance.database;
    if (subjectCode != null) {
      return db.query(
        'flashcards',
        where: 'subject_code = ?',
        whereArgs: [subjectCode],
        orderBy: 'id DESC',
      );
    }
    return db.query('flashcards', orderBy: 'id DESC');
  }

  Future<void> setFlashcardMastered(int id, bool mastered) async {
    final db = await instance.database;
    await db.update(
      'flashcards',
      {'is_mastered': mastered ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteFlashcard(int id) async {
    final db = await instance.database;
    return db.delete('flashcards', where: 'id = ?', whereArgs: [id]);
  }

  // --- Quiz Attempts ---

  Future<int> insertQuizAttempt(Map<String, dynamic> row) async {
    final db = await instance.database;
    return db.insert('quiz_attempts', row);
  }

  Future<List<Map<String, dynamic>>> getQuizAttempts() async {
    final db = await instance.database;
    return db.query('quiz_attempts', orderBy: 'attempted_at DESC');
  }

  // --- Bookmarked Cases ---

  Future<Set<String>> getBookmarkedCaseIds() async {
    final db = await instance.database;
    final rows = await db.query('bookmarked_cases', columns: ['case_id']);
    return rows.map((r) => r['case_id'] as String).toSet();
  }

  Future<void> setCaseBookmarked(String caseId, bool bookmarked) async {
    final db = await instance.database;
    if (bookmarked) {
      await db.insert('bookmarked_cases', {
        'case_id': caseId,
        'bookmarked_at': DateTime.now().toIso8601String(),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    } else {
      await db.delete(
        'bookmarked_cases',
        where: 'case_id = ?',
        whereArgs: [caseId],
      );
    }
  }

  // --- Study Activity & Streak ---

  Future<void> recordStudyActivity(String dateKey) async {
    final db = await instance.database;
    await db.insert('study_activity', {
      'activity_date': dateKey,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  Future<List<String>> getStudyActivityDates() async {
    final db = await instance.database;
    final rows = await db.query(
      'study_activity',
      orderBy: 'activity_date DESC',
    );
    return rows.map((r) => r['activity_date'] as String).toList();
  }

  // --- User Profile ---

  Future<Map<String, dynamic>?> getUserProfile() async {
    final db = await instance.database;
    final rows = await db.query('user_profile', where: 'id = 1', limit: 1);
    return rows.isNotEmpty ? rows.first : null;
  }

  Future<void> saveUserProfile(Map<String, dynamic> profile) async {
    final db = await instance.database;
    await db.insert(
      'user_profile',
      profile,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // --- App Settings ---

  Future<String?> getSetting(String key) async {
    final db = await instance.database;
    final rows = await db.query(
      'app_settings',
      where: 'key = ?',
      whereArgs: [key],
      limit: 1,
    );
    return rows.isNotEmpty ? rows.first['value'] as String? : null;
  }

  Future<void> setSetting(String key, String value) async {
    final db = await instance.database;
    await db.insert('app_settings', {
      'key': key,
      'value': value,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  // --- Notifications ---

  Future<int> insertNotification(Map<String, dynamic> row) async {
    final db = await instance.database;
    return db.insert('notifications', row);
  }

  Future<List<Map<String, dynamic>>> getNotifications() async {
    final db = await instance.database;
    return db.query('notifications', orderBy: 'created_at DESC');
  }

  Future<int> getUnreadNotificationCount() async {
    final db = await instance.database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) AS count FROM notifications WHERE is_read = 0',
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<void> markNotificationRead(int id) async {
    final db = await instance.database;
    await db.update(
      'notifications',
      {'is_read': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> markAllNotificationsRead() async {
    final db = await instance.database;
    await db.update('notifications', {'is_read': 1});
  }

  Future<void> deleteNotification(int id) async {
    final db = await instance.database;
    await db.delete('notifications', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> close() async {
    final db = await instance.database;
    await db.close();
  }
}
