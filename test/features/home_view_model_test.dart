import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/app_settings.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/income_source.dart';
import 'package:payswing/domain/entities/recurring_item.dart';
import 'package:payswing/domain/entities/transaction_entry.dart';
import 'package:payswing/domain/repositories/repository_providers.dart';
import 'package:payswing/features/home/viewmodel/home_view_model.dart';

import '../helpers/test_container.dart';

void main() {
  late TestApp app;

  Future<HomeState> home() async {
    app.listen(homeViewModelProvider);
    await settle();
    return app.read(homeViewModelProvider.future);
  }

  Future<void> seed({int balance = 100000}) async {
    await app
        .read(settingsRepositoryProvider)
        .save(
          AppSettings(onboardingComplete: true, startingBalanceMinor: balance),
        );
    await app
        .read(incomeSourceRepositoryProvider)
        .add(
          IncomeSource(
            name: 'Clients',
            expectedAmountMinor: 200000,
            frequency: IncomeFrequency.irregular,
            nextExpectedDate: DateTime(2026, 5, 24),
          ),
        );
    await app
        .read(recurringItemRepositoryProvider)
        .add(
          const RecurringItem(
            name: 'Internet',
            amountMinor: 6000,
            frequency: BillFrequency.monthly,
            dueDay: 18,
          ),
        );
    await app
        .read(recurringItemRepositoryProvider)
        .add(
          const RecurringItem(
            name: 'Streaming',
            amountMinor: 1500,
            frequency: BillFrequency.monthly,
            dueDay: 20,
            isEssential: false,
          ),
        );
  }

  setUp(() => app = createTestApp());

  test('a fresh install is a new user with nothing safe to spend', () async {
    final s = await home();
    expect(s.isNewUser, isTrue);
    expect(s.leftTodayMinor, 0);
    expect(s.summary.nextIncomeKnown, isFalse);
  });

  test('computes the daily number from balance, bills and buffer', () async {
    await seed();
    final s = await home();
    // No history: buffer = 20% of expected 200000 = 40000.
    // (100000 - 7500 - 40000) / 10 days = 5250.
    expect(s.isNewUser, isFalse);
    expect(s.summary.bufferTargetMinor, 40000);
    expect(s.summary.billsDue.map((b) => b.item.name), [
      'Internet',
      'Streaming',
    ]);
    expect(s.dailyAllowanceMinor, 5250);
    expect(s.leftTodayMinor, 5250);
  });

  test('spending today lowers what is left but not the allowance', () async {
    await seed();
    await app
        .read(transactionRepositoryProvider)
        .add(
          TransactionEntry(
            type: TransactionType.expense,
            amountMinor: 2000,
            date: testNow,
          ),
        );
    final s = await home();
    expect(s.dailyAllowanceMinor, 5250);
    expect(s.spentTodayMinor, 2000);
    expect(s.leftTodayMinor, 3250);
    expect(s.recent, hasLength(1));
  });

  test('overspending is reported and left today stays at zero', () async {
    await seed();
    await app
        .read(transactionRepositoryProvider)
        .add(
          TransactionEntry(
            type: TransactionType.expense,
            amountMinor: 9000,
            date: testNow,
          ),
        );
    final s = await home();
    expect(s.leftTodayMinor, 0);
    expect(s.overspentTodayMinor, 9000 - 5250);
  });

  test('Bad month mode trims non-essential bills', () async {
    await seed();
    await home();
    expect(
      await app.read(homeViewModelProvider.notifier).setBadMonthMode(true),
      isNull,
    );
    final s = await home();
    expect(s.settings.badMonthMode, isTrue);
    expect(s.summary.trimmedBills.single.item.name, 'Streaming');
    expect(s.dailyAllowanceMinor, (100000 - 6000 - 40000) ~/ 10);
  });

  test('paying a bill removes it and keeps the allowance consistent', () async {
    await seed();
    final before = await home();
    final internet = before.summary.billsDue.first;
    await app.read(homeViewModelProvider.notifier).markBillPaid(internet);
    final after = await home();
    expect(after.summary.billsDue.map((b) => b.item.name), ['Streaming']);
    // Paid from the balance and no longer due: the number is unchanged.
    expect(after.dailyAllowanceMinor, before.dailyAllowanceMinor);
  });

  test('deleting a bill payment makes the bill due again', () async {
    await seed();
    final internet = (await home()).summary.billsDue.first;
    final vm = app.read(homeViewModelProvider.notifier);
    await vm.markBillPaid(internet);
    final payment = (await home()).recent.single;
    expect(await vm.deleteTransaction(payment), isNull);
    final s = await home();
    expect(s.recent, isEmpty);
    expect(s.summary.billsDue.map((b) => b.item.name), contains('Internet'));
  });

  test('restoreTransaction undoes a delete', () async {
    await seed();
    await app
        .read(transactionRepositoryProvider)
        .add(
          TransactionEntry(
            type: TransactionType.expense,
            amountMinor: 500,
            date: testNow,
            note: 'Coffee',
          ),
        );
    final vm = app.read(homeViewModelProvider.notifier);
    final entry = (await home()).recent.single;
    await vm.deleteTransaction(entry);
    expect((await home()).recent, isEmpty);
    await vm.restoreTransaction(entry);
    expect((await home()).recent.single.note, 'Coffee');
  });
}
