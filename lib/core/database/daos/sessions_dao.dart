import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/sessions_table.dart';

part 'sessions_dao.g.dart';

@DriftAccessor(tables: [SessionsTable])
class SessionsDao extends DatabaseAccessor<AppDatabase>
    with _$SessionsDaoMixin {
  SessionsDao(super.db);

  Future<SessionRow?> getSessionById(int id) {
    return (select(
      sessionsTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<SessionRow?> getSessionByScheduleAndDate(int scheduleId, String date) {
    return (select(sessionsTable)
          ..where((t) => t.scheduleId.equals(scheduleId) & t.date.equals(date)))
        .getSingleOrNull();
  }

  Future<List<SessionRow>> getSessionsForSchedule(
    int scheduleId, {
    String? monthYear,
  }) {
    final stmt = select(sessionsTable)
      ..where((t) => t.scheduleId.equals(scheduleId));
    if (monthYear != null && monthYear.isNotEmpty) {
      stmt.where((t) => t.date.like('$monthYear-%'));
    }
    stmt.orderBy([
      (t) => OrderingTerm.desc(t.date),
      (t) => OrderingTerm.desc(t.id),
    ]);
    return stmt.get();
  }

  Future<List<SessionRow>> getAllSessions() {
    return (select(sessionsTable)..orderBy([
          (t) => OrderingTerm.desc(t.date),
          (t) => OrderingTerm.desc(t.id),
        ]))
        .get();
  }

  Future<int> insertSession(SessionsTableCompanion entry) {
    return into(sessionsTable).insert(entry);
  }

  Future<int> updateSessionStatus({
    required int sessionId,
    required String status,
    String? cancellationReason,
  }) {
    return (update(sessionsTable)..where((t) => t.id.equals(sessionId))).write(
      SessionsTableCompanion(
        status: Value(status),
        cancellationReason: Value(cancellationReason),
      ),
    );
  }
}
