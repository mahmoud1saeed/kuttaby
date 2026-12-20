import 'dart:async';

import 'package:flutter/material.dart';

import 'app.dart';
import 'core/backup/auto_backup_service.dart';
import 'core/database/app_session_controller.dart';
import 'core/di/injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  unawaited(sl<AutoBackupService>().start());
  runApp(KuttabyApp(sessionController: sl<AppSessionController>()));
}
