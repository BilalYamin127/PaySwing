import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/data/database/app_database.dart';
import 'package:payswing/data/database/seed_data.dart';
import 'package:payswing/data/demo/demo_data.dart';
import 'package:payswing/data/repositories/drift_backup_repository.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/services/safe_to_spend.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late DriftBackupRepository repo;
  final now = DateTime(2026, 5, 14, 10);

  setUp(() {
    db = newTestDatabase();
    repo = DriftBackupRepository(db);
  });
  tearDown(() => db.close());

  test('replaceAll then export returns the same data', () async {
    final demo = buildDemoSnapshot(now);
    await repo.replaceAll(demo);
    final exported = await repo.exportSnapshot(now: now);
    expect(exported.settings, demo.settings);
    expect(exported.categories, demo.categories);
    expect(exported.incomeSources, demo.incomeSources);
    expect(exported.recurringItems, demo.recurringItems);
    // Drift stores whole seconds; demo dates have none.
    expect(exported.transactions, demo.transactions);
  });

  test('deleteAll returns to first-launch state', () async {
    await repo.loadDemoData(now: now);
    await repo.deleteAll();
    final s = await repo.exportSnapshot(now: now);
    expect(s.transactions, isEmpty);
    expect(s.recurringItems, isEmpty);
    expect(s.incomeSources, isEmpty);
    expect(s.categories, hasLength(defaultCategories.length));
    expect(s.settings.onboardingComplete, isFalse);
  });

  test('demo data gives a positive daily number with history', () async {
    final demo = buildDemoSnapshot(now);
    expect(demo.transactions.length, greaterThan(100));
    final net = demo.transactions.fold(0, (s, t) => s + t.signedAmountMinor);
    final history = [
      for (final m in [2, 3, 4])
        demo.transactions
            .where((t) => t.type == TransactionType.income && t.date.month == m)
            .fold(0, (s, t) => s + t.amountMinor),
    ];
    final result = SafeToSpendCalculator.calculate(
      now: now,
      balanceMinor: demo.settings.startingBalanceMinor + net,
      bills: demo.recurringItems,
      sources: demo.incomeSources,
      recentMonthlyIncomeMinor: history,
      bufferPercent: demo.settings.bufferPercent,
      badMonthMode: false,
    );
    expect(result.safeToSpendTodayMinor, greaterThan(0));
    expect(result.billsDue, isNotEmpty);
  });
}
