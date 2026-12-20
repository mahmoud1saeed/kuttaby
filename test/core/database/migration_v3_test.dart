import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('kuttaby_mig_v3_');
  });

  tearDown(() async {
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('upgrades v2 database to v3 preserving existing M1-M3 data', () async {
    final dbFile = File(p.join(tempDir.path, 'legacy_v2.sqlite'));
    final raw = sqlite3.open(dbFile.path);
    raw.execute('''
      CREATE TABLE schedules (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL, category TEXT NOT NULL, days TEXT NOT NULL,
        start_time TEXT NOT NULL, end_time TEXT NOT NULL, description TEXT,
        is_active INTEGER NOT NULL DEFAULT 1
      );
      CREATE TABLE families (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        parent_name TEXT NOT NULL, parent_phone TEXT NOT NULL,
        alternative_phone TEXT, relationship TEXT, notes TEXT,
        created_at INTEGER NOT NULL
      );
      CREATE TABLE payment_plans (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL, default_amount REAL NOT NULL,
        days_per_week INTEGER, description TEXT,
        is_active INTEGER NOT NULL DEFAULT 1
      );
      CREATE TABLE students (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL, birth_date INTEGER, phone TEXT,
        schedule_id INTEGER NOT NULL, plan_id INTEGER, family_id INTEGER,
        fee_type TEXT NOT NULL DEFAULT 'plan', custom_amount REAL,
        discount_type TEXT, discount_value REAL, notes TEXT,
        is_active INTEGER NOT NULL DEFAULT 1, created_at INTEGER NOT NULL,
        archived_at INTEGER
      );
      CREATE TABLE student_notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        student_id INTEGER NOT NULL, content TEXT NOT NULL,
        category TEXT NOT NULL DEFAULT 'general',
        created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL
      );
      CREATE TABLE monthly_payments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        student_id INTEGER NOT NULL, month_year TEXT NOT NULL,
        base_amount REAL NOT NULL, discount_amount REAL NOT NULL DEFAULT 0,
        required_amount REAL NOT NULL, paid_amount REAL NOT NULL DEFAULT 0,
        status TEXT NOT NULL DEFAULT 'unpaid', notes TEXT,
        created_at INTEGER NOT NULL, UNIQUE(student_id, month_year)
      );
      CREATE TABLE payment_transactions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        monthly_payment_id INTEGER NOT NULL, batch_id TEXT,
        amount REAL NOT NULL, paid_at INTEGER NOT NULL, notes TEXT
      );
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL, amount REAL NOT NULL,
        category TEXT NOT NULL DEFAULT 'supplies', date TEXT NOT NULL, notes TEXT
      );
      INSERT INTO schedules (name, category, days, start_time, end_time)
        VALUES ('صباحي', 'boys', 'السبت', '08:00', '10:00');
      INSERT INTO students (name, schedule_id, created_at)
        VALUES ('يوسف', 1, 1700000000);
      INSERT INTO monthly_payments (student_id, month_year, base_amount, required_amount, created_at)
        VALUES (1, '2026-12', 200, 200, 1700000000);
      PRAGMA user_version = 2;
    ''');
    raw.close();

    final db = AppDatabase(NativeDatabase(dbFile));
    addTearDown(db.close);

    final schedules = await db.schedulesDao.getAllSchedules();
    final students = await db.studentsDao.getStudents();
    final payments = await db.monthlyPaymentsDao.getPaymentsForMonth('2026-12');
    expect(schedules.single.name, 'صباحي');
    expect(students.single.name, 'يوسف');
    expect(payments.single.requiredAmount, 200);

    // New v3 tables exist and accept writes immediately after upgrade.
    await db.studentProgressDao.insertProgress(
      StudentProgressTableCompanion.insert(
        studentId: students.single.id,
        date: '2026-12-20',
        memorizationLevel: const Value('ممتاز'),
      ),
    );
    final sessionId = await db.sessionsDao.insertSession(
      SessionsTableCompanion.insert(
        scheduleId: schedules.single.id,
        date: '2026-12-20',
      ),
    );
    await db.attendanceRecordsDao.insertRecord(
      AttendanceRecordsTableCompanion.insert(
        studentId: students.single.id,
        scheduleId: schedules.single.id,
        sessionId: sessionId,
        date: '2026-12-20',
      ),
    );

    expect(
      await db.studentProgressDao.getProgressForStudent(students.single.id),
      hasLength(1),
    );
    expect(
      await db.attendanceRecordsDao.getRecordsForSession(sessionId),
      hasLength(1),
    );
  });
}
