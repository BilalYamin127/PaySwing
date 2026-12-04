import '../entities/backup_snapshot.dart';

abstract interface class BackupRepository {
  /// Reads every table into a snapshot.
  Future<BackupSnapshot> exportSnapshot({required DateTime now});

  /// Replaces all stored data with [snapshot], atomically.
  Future<void> replaceAll(BackupSnapshot snapshot);

  /// Deletes everything and restores the first-launch state.
  Future<void> deleteAll();

  /// Replaces all data with realistic sample data. Debug builds only.
  Future<void> loadDemoData({required DateTime now});
}
