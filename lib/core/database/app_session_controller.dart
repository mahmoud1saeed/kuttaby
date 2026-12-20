import 'package:flutter/foundation.dart';

/// Notifies the root app shell to recreate navigation and cubits after
/// the SQLite database file is replaced and reopened during restore.
class AppSessionController extends ValueNotifier<int> {
  AppSessionController() : super(0);

  void notifyDatabaseRestored() {
    value += 1;
  }
}
