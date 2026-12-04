import 'package:freezed_annotation/freezed_annotation.dart';

import 'app_settings.dart';
import 'category.dart';
import 'income_source.dart';
import 'recurring_item.dart';
import 'transaction_entry.dart';

part 'backup_snapshot.freezed.dart';
part 'backup_snapshot.g.dart';

/// Everything the app stores, as written to and read from a backup file.
@freezed
abstract class BackupSnapshot with _$BackupSnapshot {
  const factory BackupSnapshot({
    @Default('PaySwing') String app,
    required int formatVersion,
    required DateTime exportedAt,
    required AppSettings settings,
    required List<Category> categories,
    required List<IncomeSource> incomeSources,
    required List<RecurringItem> recurringItems,
    required List<TransactionEntry> transactions,
  }) = _BackupSnapshot;

  factory BackupSnapshot.fromJson(Map<String, dynamic> json) =>
      _$BackupSnapshotFromJson(json);
}
