import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:payswing/data/database/app_database.dart';

/// Fresh in-memory database with default seed data.
AppDatabase newTestDatabase() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return AppDatabase.forTesting(NativeDatabase.memory());
}
