import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('mergeFamilies atomically moves siblings and deletes source', () async {
    final s1 = await db.schedulesDao.insertSchedule(
      SchedulesTableCompanion.insert(
        name: 'صباحي',
        category: 'boys',
        days: 'السبت',
        startTime: '08:00',
        endTime: '10:00',
      ),
    );
    final s2 = await db.schedulesDao.insertSchedule(
      SchedulesTableCompanion.insert(
        name: 'مسائي',
        category: 'girls',
        days: 'الأحد',
        startTime: '16:00',
        endTime: '18:00',
      ),
    );

    final targetId = await db.familiesDao.insertFamily(
      FamiliesTableCompanion.insert(
        parentName: 'أحمد محمد',
        parentPhone: '01001112222',
        notes: const Value('ملاحظة الهدف'),
      ),
    );
    final sourceId = await db.familiesDao.insertFamily(
      FamiliesTableCompanion.insert(
        parentName: 'أحمد (مكرر)',
        parentPhone: '01223334444',
        notes: const Value('ملاحظة المصدر'),
      ),
    );

    await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'يوسف أحمد',
        scheduleId: Value(s1),
        familyId: Value(targetId),
      ),
    );
    await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'مريم أحمد',
        scheduleId: Value(s2),
        familyId: Value(sourceId),
      ),
    );

    await db.familiesDao.mergeFamilies(
      sourceFamilyId: sourceId,
      targetFamilyId: targetId,
    );

    final sourceAfter = await db.familiesDao.getFamilyById(sourceId);
    final targetAfter = await db.familiesDao.getFamilyById(targetId);
    final members = await db.familiesDao.getMembersWithSchedule(targetId);

    expect(sourceAfter, isNull);
    expect(targetAfter, isNotNull);
    expect(targetAfter!.alternativePhone, '01223334444');
    expect(targetAfter.notes, contains('ملاحظة الهدف'));
    expect(targetAfter.notes, contains('ملاحظة المصدر'));
    expect(members.length, 2);
  });

  test('mergeFamilies throws when source family does not exist', () async {
    final targetId = await db.familiesDao.insertFamily(
      FamiliesTableCompanion.insert(parentName: 'خالد', parentPhone: '0100'),
    );

    expect(
      () => db.familiesDao.mergeFamilies(
        sourceFamilyId: 999,
        targetFamilyId: targetId,
      ),
      throwsA(isA<StateError>()),
    );
  });
}
