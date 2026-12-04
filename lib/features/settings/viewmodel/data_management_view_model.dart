import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/platform/file_service.dart';
import '../../../core/utils/action_result.dart';
import '../../../core/utils/clock.dart';
import '../../../domain/entities/backup_snapshot.dart';
import '../../../domain/repositories/repository_providers.dart';
import '../../../domain/services/backup_codec.dart';

part 'data_management_view_model.g.dart';

/// Result of picking a backup file: either a snapshot to confirm or an error.
typedef PickedBackup = ({BackupSnapshot? snapshot, String? error});

/// Export, import, delete-all and demo data. State is true while busy.
@riverpod
class DataManagementViewModel extends _$DataManagementViewModel {
  @override
  bool build() => false;

  Future<String?> _busy(Future<void> Function() action) async {
    if (state) return null;
    state = true;
    try {
      return await runAction(action);
    } finally {
      if (ref.mounted) state = false;
    }
  }

  String _fileName(DateTime now) =>
      '${AppConstants.exportFilePrefix}-${DateFormat('yyyy-MM-dd').format(now)}.json';

  Future<String> _backupJson(DateTime now) async {
    final snapshot = await ref
        .read(backupRepositoryProvider)
        .exportSnapshot(now: now);
    return BackupCodec.encode(snapshot);
  }

  /// Saves the backup where the user chooses. Returns a message to show.
  Future<String> exportToDevice() async {
    var saved = false;
    final error = await _busy(() async {
      final now = ref.read(clockProvider)();
      saved = await ref
          .read(fileServiceProvider)
          .saveText(_fileName(now), await _backupJson(now));
    });
    return error ?? (saved ? 'Backup saved.' : 'Export cancelled.');
  }

  /// Opens the share sheet with the backup file. Returns an error or null.
  Future<String?> shareBackup() => _busy(() async {
    final now = ref.read(clockProvider)();
    await ref
        .read(fileServiceProvider)
        .shareText(_fileName(now), await _backupJson(now));
  });

  /// Lets the user pick a backup and checks it. Nothing is changed yet.
  Future<PickedBackup> pickBackup() async {
    BackupSnapshot? snapshot;
    String? cancelled;
    final error = await _busy(() async {
      final text = await ref.read(fileServiceProvider).pickJsonText();
      if (text == null) {
        cancelled = 'Import cancelled.';
        return;
      }
      snapshot = BackupCodec.decode(text);
    });
    return (snapshot: snapshot, error: error ?? cancelled);
  }

  /// Replaces all data with the picked backup. Returns an error or null.
  Future<String?> confirmImport(BackupSnapshot snapshot) => _busy(
    () => ref
        .read(backupRepositoryProvider)
        .replaceAll(
          snapshot.copyWith(
            settings: snapshot.settings.copyWith(onboardingComplete: true),
          ),
        ),
  );

  Future<String?> deleteAllData() =>
      _busy(() => ref.read(backupRepositoryProvider).deleteAll());

  Future<String?> loadDemoData() => _busy(
    () => ref
        .read(backupRepositoryProvider)
        .loadDemoData(now: ref.read(clockProvider)()),
  );
}

/// Short summary for the import confirmation dialog.
String describeBackup(BackupSnapshot s) {
  final date = DateFormat.yMMMd().format(s.exportedAt);
  final count = s.transactions.length;
  return 'Backup from $date with $count transactions, '
      '${s.recurringItems.length} bills and ${s.incomeSources.length} income sources.';
}
