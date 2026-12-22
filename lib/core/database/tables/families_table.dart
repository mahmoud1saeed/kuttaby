import 'package:drift/drift.dart';

@DataClassName('FamilyRow')
class FamiliesTable extends Table {
  @override
  String get tableName => 'families';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get parentName => text().withLength(min: 1, max: 120)();
  TextColumn get parentPhone => text().withLength(min: 1, max: 30)();
  TextColumn get alternativePhone => text().nullable()();
  TextColumn get relationship => text().nullable()();
  TextColumn get discountType => text().nullable()();
  RealColumn get discountValue => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
