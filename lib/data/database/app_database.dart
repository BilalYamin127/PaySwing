import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/enums.dart';
import 'seed_data.dart';
import 'tables/categories_table.dart';
import 'tables/income_sources_table.dart';
import 'tables/recurring_items_table.dart';
import 'tables/settings_table.dart';
import 'tables/transactions_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Transactions, Categories, IncomeSources, RecurringItems, Settings],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'payswing'));

  /// In-memory database, used by tests.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await seedDefaults();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Inserts the settings row and default categories. Also used after
  /// "Delete all data" so the app returns to a fresh state.
  Future<void> seedDefaults() async {
    await into(settings)
        .insert(SettingsCompanion.insert(), mode: InsertMode.insertOrIgnore);
    await batch((b) {
      b.insertAll(categories, [
        for (final (i, c) in defaultCategories.indexed)
          CategoriesCompanion.insert(
            name: c.name,
            iconKey: Value(c.iconKey),
            colorValue: c.colorValue,
            isEssential: Value(c.essential),
            sortOrder: Value(i),
          ),
      ]);
    });
  }
}

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}
