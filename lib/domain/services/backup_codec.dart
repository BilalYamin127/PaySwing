import 'dart:convert';

import '../../core/constants/app_constants.dart';
import '../../core/errors/app_failure.dart';
import '../entities/backup_snapshot.dart';

/// Turns snapshots into the JSON backup file and back, with checks that
/// give clear messages for wrong or damaged files.
abstract final class BackupCodec {
  static String encode(BackupSnapshot snapshot) =>
      const JsonEncoder.withIndent('  ').convert(snapshot.toJson());

  static BackupSnapshot decode(String text) {
    final Object? json;
    try {
      json = jsonDecode(text);
    } on FormatException catch (e) {
      throw ImportFailure('This file is not a valid backup (not JSON).', e);
    }
    if (json is! Map<String, dynamic> || json['app'] != 'PaySwing') {
      throw const ImportFailure('This file is not a PaySwing backup.');
    }
    final version = json['formatVersion'];
    if (version is! int || version > AppConstants.exportFormatVersion) {
      throw const ImportFailure(
        'This backup was made by a newer version of PaySwing. Update the app first.',
      );
    }
    final BackupSnapshot snapshot;
    try {
      snapshot = BackupSnapshot.fromJson(json);
    } catch (e) {
      throw ImportFailure('This backup file is damaged or incomplete.', e);
    }
    _checkReferences(snapshot);
    return snapshot;
  }

  static void _checkReferences(BackupSnapshot s) {
    final categoryIds = s.categories.map((c) => c.id).toSet();
    final sourceIds = s.incomeSources.map((x) => x.id).toSet();
    final billIds = s.recurringItems.map((x) => x.id).toSet();
    final allHaveIds =
        !categoryIds.contains(null) &&
        !sourceIds.contains(null) &&
        !billIds.contains(null) &&
        s.transactions.every((t) => t.id != null);
    final refsOk =
        s.transactions.every(
          (t) =>
              (t.categoryId == null || categoryIds.contains(t.categoryId)) &&
              (t.sourceId == null || sourceIds.contains(t.sourceId)),
        ) &&
        s.recurringItems.every(
          (b) => b.categoryId == null || categoryIds.contains(b.categoryId),
        );
    final amountsOk =
        s.transactions.every((t) => t.amountMinor >= 0) &&
        s.recurringItems.every((b) => b.amountMinor >= 0);
    if (!allHaveIds || !refsOk || !amountsOk) {
      throw const ImportFailure('This backup file is damaged or incomplete.');
    }
  }
}
