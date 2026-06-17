import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'medicine.db');

    return await openDatabase(
      path,
      version: 5,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE medicines(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            userId TEXT,
            patientName TEXT,
            medicineName TEXT,
            cnic INTEGER,
            age TEXT,
            time TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE history(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            userId TEXT,
            medicineId INTEGER,
            patientName TEXT,
            medicineName TEXT,
            cnic INTEGER,
            age TEXT,
            scheduledTime TEXT,
            status TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS history(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              medicineId INTEGER,
              scheduledTime TEXT,
              status TEXT
            )
          ''');
        }
        if (oldVersion < 3) {
          await db.execute('ALTER TABLE medicines ADD COLUMN patientName TEXT DEFAULT ""');
          await db.execute('ALTER TABLE medicines ADD COLUMN medicineName TEXT DEFAULT ""');
          await db.execute('ALTER TABLE medicines ADD COLUMN cnic INTEGER DEFAULT 0');
          await db.execute('ALTER TABLE medicines ADD COLUMN age TEXT DEFAULT ""');
        }
        if (oldVersion < 4) {
          await db.execute('ALTER TABLE history ADD COLUMN patientName TEXT DEFAULT ""');
          await db.execute('ALTER TABLE history ADD COLUMN medicineName TEXT DEFAULT ""');
          await db.execute('ALTER TABLE history ADD COLUMN cnic INTEGER DEFAULT 0');
          await db.execute('ALTER TABLE history ADD COLUMN age TEXT DEFAULT ""');
        }
        if (oldVersion < 5) {
          await db.execute('ALTER TABLE medicines ADD COLUMN userId TEXT DEFAULT ""');
          await db.execute('ALTER TABLE history ADD COLUMN userId TEXT DEFAULT ""');
        }
      },
    );
  }

  // ✅ Duplicate medicine check — same userId + same medicineName (case-insensitive)
  Future<bool> isMedicineExists(String userId, String medicineName) async {
    final db = await database;
    final result = await db.query(
      'medicines',
      where: 'userId = ? AND LOWER(medicineName) = LOWER(?)',
      whereArgs: [userId, medicineName],
    );
    return result.isNotEmpty;
  }

  Future<int> insertMedicine(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert("medicines", data);
  }

  Future<List<Map<String, dynamic>>> getMedicines(String userId) async {
    final db = await database;
    return await db.query(
      "medicines",
      where: "userId = ?",
      whereArgs: [userId],
    );
  }

  Future<int> updateMedicine(int id, Map<String, dynamic> data) async {
    final db = await database;
    return await db.update("medicines", data, where: "id = ?", whereArgs: [id]);
  }

  Future<int> deleteMedicine(int id) async {
    final db = await database;
    return await db.delete("medicines", where: "id = ?", whereArgs: [id]);
  }

  Future<int> insertHistory(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert("history", data);
  }

  Future<int> updateHistoryStatus(int id, String status) async {
    final db = await database;
    return await db.update(
      "history",
      {"status": status},
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<void> deleteTodayHistory(int medicineId, String todayPrefix) async {
    final db = await database;
    await db.delete(
      'history',
      where: "medicineId = ? AND scheduledTime LIKE ?",
      whereArgs: [medicineId, "$todayPrefix%"],
    );
  }

  Future<List<Map<String, dynamic>>> getPendingHistories(String userId) async {
    final db = await database;
    return await db.query(
      "history",
      where: "status = ? AND userId = ?",
      whereArgs: ["PENDING", userId],
    );
  }

  Future<List<Map<String, dynamic>>> getAllHistories(String userId) async {
    final db = await database;
    return await db.query(
      "history",
      where: "userId = ?",
      whereArgs: [userId],
    );
  }

  Future<List<Map<String, dynamic>>> getLastMonthHistories(String userId) async {
    final db = await database;
    final oneMonthAgo = DateTime.now().subtract(const Duration(days: 30));
    final prefix =
        "${oneMonthAgo.year}-${oneMonthAgo.month.toString().padLeft(2, '0')}-${oneMonthAgo.day.toString().padLeft(2, '0')}";

    return await db.rawQuery(
      "SELECT * FROM history WHERE userId = ? AND scheduledTime >= ? ORDER BY scheduledTime DESC",
      [userId, prefix],
    );
  }

  Future<Map<String, dynamic>?> getTodayHistory(int medicineId) async {
    final db = await database;
    final now = DateTime.now();
    final todayPrefix =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

    final result = await db.query(
      'history',
      where: "medicineId = ? AND scheduledTime LIKE ?",
      whereArgs: [medicineId, "$todayPrefix%"],
    );

    if (result.isEmpty) return null;

    final taken = result.where((e) => e['status'] == 'TAKEN').toList();
    if (taken.isNotEmpty) return taken.first;

    final missed = result.where((e) => e['status'] == 'MISSED').toList();
    if (missed.isNotEmpty) return missed.first;

    return result.first;
  }

  Future<void> deleteHistoryByMedicineId(int medicineId) async {
    final db = await database;
    await db.delete(
      "history",
      where: "medicineId = ?",
      whereArgs: [medicineId],
    );
  }

  Future<void> cleanDuplicateHistory(int medicineId, String todayPrefix) async {
    final db = await database;

    final result = await db.query(
      'history',
      where: "medicineId = ? AND scheduledTime LIKE ?",
      whereArgs: [medicineId, "$todayPrefix%"],
      orderBy: "id ASC",
    );

    if (result.length <= 1) return;

    Map<String, dynamic>? keepRecord;

    for (var r in result) {
      if (r['status'] == 'TAKEN') {
        keepRecord = r;
        break;
      }
    }

    if (keepRecord == null) {
      for (var r in result) {
        if (r['status'] == 'MISSED') {
          keepRecord = r;
          break;
        }
      }
    }

    keepRecord ??= result.first;
    final keepId = keepRecord['id'];

    await db.delete(
      'history',
      where: "medicineId = ? AND scheduledTime LIKE ? AND id != ?",
      whereArgs: [medicineId, "$todayPrefix%", keepId],
    );
  }
}