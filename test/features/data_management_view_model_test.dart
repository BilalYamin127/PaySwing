import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/data/demo/demo_data.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/transaction_entry.dart';
import 'package:payswing/domain/repositories/repository_providers.dart';
import 'package:payswing/domain/services/backup_codec.dart';
import 'package:payswing/features/settings/viewmodel/data_management_view_model.dart';

import '../helpers/test_container.dart';

void main() {
  late TestApp app;
  setUp(() {
    app = createTestApp();
    app.listen(dataManagementViewModelProvider);
  });

  DataManagementViewModel vm() =>
      app.read(dataManagementViewModelProvider.notifier);

  test('export saves a dated JSON backup', () async {
    await app
        .read(transactionRepositoryProvider)
        .add(
          TransactionEntry(
            type: TransactionType.income,
            amountMinor: 5000,
            date: testNow,
          ),
        );
    expect(await vm().exportToDevice(), 'Backup saved.');
    expect(app.files.savedName, 'payswing-backup-2026-05-14.json');
    final decoded = BackupCodec.decode(app.files.savedContent!);
    expect(decoded.transactions.single.amountMinor, 5000);
    expect(app.read(dataManagementViewModelProvider), isFalse);
  });

  test('cancelled export says so', () async {
    app.files.cancelSave = true;
    expect(await vm().exportToDevice(), 'Export cancelled.');
  });

  test('share sends the same backup', () async {
    expect(await vm().shareBackup(), isNull);
    expect(BackupCodec.decode(app.files.sharedContent!).categories, isNotEmpty);
  });

  test('import: pick, describe, confirm replaces data', () async {
    final demo = buildDemoSnapshot(testNow);
    app.files.fileToPick = BackupCodec.encode(
      demo.copyWith(
        settings: demo.settings.copyWith(onboardingComplete: false),
      ),
    );
    final picked = await vm().pickBackup();
    expect(picked.error, isNull);
    expect(
      describeBackup(picked.snapshot!),
      contains('${demo.transactions.length} transactions'),
    );
    expect(await vm().confirmImport(picked.snapshot!), isNull);
    final all = await app.read(transactionRepositoryProvider).getAll();
    expect(all, hasLength(demo.transactions.length));
    expect(
      (await app.read(settingsRepositoryProvider).get()).onboardingComplete,
      isTrue,
    );
  });

  test('import reports cancelled and invalid files', () async {
    app.files.fileToPick = null;
    expect((await vm().pickBackup()).error, 'Import cancelled.');
    app.files.fileToPick = '{"hello": 1}';
    final bad = await vm().pickBackup();
    expect(bad.snapshot, isNull);
    expect(bad.error, 'This file is not a PaySwing backup.');
  });

  test('delete all and demo data', () async {
    expect(await vm().loadDemoData(), isNull);
    expect(await app.read(transactionRepositoryProvider).getAll(), isNotEmpty);
    expect(await vm().deleteAllData(), isNull);
    expect(await app.read(transactionRepositoryProvider).getAll(), isEmpty);
    expect(await app.read(categoryRepositoryProvider).getAll(), isNotEmpty);
  });
}
