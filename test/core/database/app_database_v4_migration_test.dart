import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';

void main() {
  test('migrates v3 database to v4 creating student_achievements', () async {
    final executor = NativeDatabase.memory(
      setup: (rawDb) {
        rawDb.execute('''
          CREATE TABLE schedules (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            category TEXT NOT NULL,
            days TEXT NOT NULL,
            start_time TEXT NOT NULL,
            end_time TEXT NOT NULL,
            description TEXT NULL,
            is_active INTEGER NOT NULL DEFAULT 1
          );
        ''');
        rawDb.execute('''
          CREATE TABLE families (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            parent_name TEXT NOT NULL,
            parent_phone TEXT NOT NULL,
            alternative_phone TEXT NULL,
            relationship TEXT NULL,
            notes TEXT NULL,
            created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
          );
        ''');
        rawDb.execute('''
          CREATE TABLE payment_plans (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            default_amount REAL NOT NULL,
            days_per_week INTEGER NULL,
            description TEXT NULL,
            is_active INTEGER NOT NULL DEFAULT 1
          );
        ''');
        rawDb.execute('''
          CREATE TABLE students (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            birth_date INTEGER NULL,
            phone TEXT NULL,
            schedule_id INTEGER NOT NULL REFERENCES schedules(id),
            plan_id INTEGER NULL REFERENCES payment_plans(id),
            family_id INTEGER NULL REFERENCES families(id),
            fee_type TEXT NOT NULL DEFAULT 'plan',
            custom_amount REAL NULL,
            discount_type TEXT NULL,
            discount_value REAL NULL,
            notes TEXT NULL,
            is_active INTEGER NOT NULL DEFAULT 1,
            created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)),
            archived_at INTEGER NULL
          );
        ''');
        rawDb.execute('''
          INSERT INTO schedules (id, name, category, days, start_time, end_time)
          VALUES (1, 'صباحي', 'boys', 'السبت', '08:00', '10:00');
        ''');
        rawDb.execute('''
          INSERT INTO students (id, name, schedule_id)
          VALUES (1, 'خالد', 1);
        ''');
        rawDb.execute('PRAGMA user_version = 3;');
      },
    );

    final db = AppDatabase(executor);
    addTearDown(db.close);

    final students = await db.studentsDao.getStudents();
    expect(students, hasLength(1));
    expect(students.first.name, 'خالد');

    final versionRow = await db.customSelect('PRAGMA user_version').getSingle();
    expect(versionRow.read<int>('user_version'), 6);

    final insertedId = await db.studentAchievementsDao.insertAchievement(
      StudentAchievementsTableCompanion.insert(
        studentId: 1,
        type: 'khatmah',
        riwayah: const Value('قالون عن نافع'),
        achievedDate: '2026-12-20',
      ),
    );
    expect(insertedId, greaterThan(0));

    final achievements = await db.studentAchievementsDao
        .getAchievementsForStudent(1);
    expect(achievements, hasLength(1));
    expect(achievements.first.riwayah, 'قالون عن نافع');
  });
}
