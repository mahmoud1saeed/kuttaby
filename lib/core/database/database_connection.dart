import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const String kKuttabDatabaseFileName = 'kuttaby.sqlite';

Future<String> getKuttabDatabasePath() async {
  final directory = await getApplicationDocumentsDirectory();
  return p.join(directory.path, kKuttabDatabaseFileName);
}

LazyDatabase openKuttabDatabaseConnection() {
  return LazyDatabase(() async {
    final file = File(await getKuttabDatabasePath());
    return NativeDatabase.createInBackground(file);
  });
}
