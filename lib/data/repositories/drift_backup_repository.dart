import 'package:drift/drift.dart';

import '../../core/constants/app_constants.dart';
import '../../domain/entities/backup_snapshot.dart';
import '../../domain/repositories/backup_repository.dart';
import '../database/app_database.dart';
import '../demo/demo_data.dart';
import '../models/mappers.dart';
import 'storage_guard.dart';

class DriftBackupRepository implements BackupRepository {
  DriftBackupRepository(this._db);

  final AppDatabase _db;

  @override
  Future<BackupSnapshot> exportSnapshot({required DateTime now}) =>
      guardStorage(
        () => _db.transaction(() async {
          final settings = await _db.select(_db.settings).getSingle();
          return BackupSnapshot(
            formatVersion: AppConstants.exportFormatVersion,
            exportedAt: now,
            settings: settings.toEntity(),
            categories: [
              for (final r in await _db.select(_db.categories).get())
                r.toEntity(),
            ],
            incomeSources: [
              for (final r in await _db.select(_db.incomeSources).get())
                r.toEntity(),
            ],
            recurringItems: [
              for (final r in await _db.select(_db.recurringItems).get())
                r.toEntity(),
            ],
            transactions: [
              for (final r in await (_db.select(
                _db.transactions,
              )..orderBy([(t) => OrderingTerm.asc(t.date)])).get())
                r.toEntity(),
            ],
          );
        }),
      );

  @override
  Future<void> replaceAll(BackupSnapshot s) => guardStorage(
    () => _db.transaction(() async {
      await _clear();
      await _db.into(_db.settings).insert(s.settings.toCompanion());
      await _db.batch((b) {
        b.insertAll(_db.categories, s.categories.map((e) => e.toCompanion()));
        b.insertAll(
          _db.incomeSources,
          s.incomeSources.map((e) => e.toCompanion()),
        );
        b.insertAll(
          _db.recurringItems,
          s.recurringItems.map((e) => e.toCompanion()),
        );
        b.insertAll(
          _db.transactions,
          s.transactions.map((e) => e.toCompanion()),
        );
      });
    }),
  );

  @override
  Future<void> deleteAll() => guardStorage(
    () => _db.transaction(() async {
      await _clear();
      await _db.seedDefaults();
    }),
  );

  @override
  Future<void> loadDemoData({required DateTime now}) =>
      replaceAll(buildDemoSnapshot(now));

  Future<void> _clear() async {
    // Children first so foreign keys never point at deleted rows.
    await _db.delete(_db.transactions).go();
    await _db.delete(_db.recurringItems).go();
    await _db.delete(_db.incomeSources).go();
    await _db.delete(_db.categories).go();
    await _db.delete(_db.settings).go();
  }
}
