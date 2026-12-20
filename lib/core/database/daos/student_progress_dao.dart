import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/student_progress_table.dart';

part 'student_progress_dao.g.dart';

@DriftAccessor(tables: [StudentProgressTable])
class StudentProgressDao extends DatabaseAccessor<AppDatabase>
    with _$StudentProgressDaoMixin {
  StudentProgressDao(super.db);

  Future<List<StudentProgressRow>> getProgressForStudent(int studentId) {
    return (select(studentProgressTable)
          ..where((t) => t.studentId.equals(studentId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.date),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  /// Append-only insert. Previous evaluations are never overwritten.
  Future<int> insertProgress(StudentProgressTableCompanion entry) {
    return into(studentProgressTable).insert(entry);
  }
}
