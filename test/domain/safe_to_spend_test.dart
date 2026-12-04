import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/income_source.dart';
import 'package:payswing/domain/entities/recurring_item.dart';
import 'package:payswing/domain/services/safe_to_spend.dart';

void main() {
  final now = DateTime(2026, 5, 14, 10);
  final payday = IncomeSource(
    id: 1,
    name: 'Clients',
    expectedAmountMinor: 200000,
    frequency: IncomeFrequency.monthly,
    nextExpectedDate: DateTime(2026, 5, 24), // 10 days away
  );
  const internet = RecurringItem(
    id: 1,
    name: 'Internet',
    amountMinor: 6000,
    frequency: BillFrequency.monthly,
    dueDay: 18,
  );
  const streaming = RecurringItem(
    id: 2,
    name: 'Streaming',
    amountMinor: 1500,
    frequency: BillFrequency.monthly,
    dueDay: 20,
    isEssential: false,
  );
  const afterPayday = RecurringItem(
    id: 3,
    name: 'Rent',
    amountMinor: 100000,
    frequency: BillFrequency.monthly,
    dueDay: 1,
  );

  SafeToSpendResult calc({
    int balance = 100000,
    List<RecurringItem> bills = const [internet, streaming, afterPayday],
    List<IncomeSource>? sources,
    List<int> history = const [150000, 120000, 180000],
    int percent = 20,
    bool badMonth = false,
  }) => SafeToSpendCalculator.calculate(
    now: now,
    balanceMinor: balance,
    bills: bills,
    sources: sources ?? [payday],
    recentMonthlyIncomeMinor: history,
    bufferPercent: percent,
    badMonthMode: badMonth,
  );

  test('applies the formula from the spec', () {
    final r = calc();
    // buffer = lowest month 120000 * 20% = 24000
    // bills before payday = 6000 + 1500 (rent is after payday)
    // (100000 - 7500 - 24000) / 10 days = 6850
    expect(r.bufferTargetMinor, 24000);
    expect(r.billsDueMinor, 7500);
    expect(r.daysInPlan, 10);
    expect(r.nextIncomeDate, DateTime(2026, 5, 24));
    expect(r.nextIncomeKnown, isTrue);
    expect(r.safeToSpendTodayMinor, 6850);
    expect(r.bufferFilledRatio, 1);
  });

  test('never goes below zero and reports the shortfall', () {
    final r = calc(balance: 20000);
    expect(r.safeToSpendTodayMinor, 0);
    expect(r.shortfallMinor, 11500);
    expect(r.bufferFilledMinor, 12500);
    expect(r.bufferFilledRatio, closeTo(12500 / 24000, 1e-9));
  });

  test('Bad month mode trims non-essential bills', () {
    final r = calc(badMonth: true);
    expect(r.billsDueMinor, 6000);
    expect(r.trimmedBills.single.item.name, 'Streaming');
    expect(r.trimmedMinor, 1500);
    expect(r.safeToSpendTodayMinor, (100000 - 6000 - 24000) ~/ 10);
  });

  test('inactive bills are ignored', () {
    final r = calc(bills: [internet.copyWith(isActive: false)]);
    expect(r.billsDueMinor, 0);
  });

  group('buffer target', () {
    test('skips months without income', () {
      expect(calc(history: [0, 90000, 150000]).bufferTargetMinor, 18000);
    });

    test('falls back to expected income when there is no history', () {
      expect(calc(history: [0, 0, 0]).bufferTargetMinor, 40000);
    });

    test('is zero with no history and no sources', () {
      expect(calc(history: const [], sources: const []).bufferTargetMinor, 0);
    });
  });

  test('uses a 30 day fallback when no income date is known', () {
    final r = calc(sources: const []);
    expect(r.nextIncomeKnown, isFalse);
    expect(r.daysInPlan, 30);
  });

  test('a small payout tomorrow does not hide rent due before payday', () {
    final weekly = IncomeSource(
      id: 2,
      name: 'Driving',
      expectedAmountMinor: 20000,
      frequency: IncomeFrequency.weekly,
      nextExpectedDate: DateTime(2026, 5, 15),
    );
    const rent = RecurringItem(
      id: 9,
      name: 'Rent',
      amountMinor: 90000,
      frequency: BillFrequency.monthly,
      dueDay: 20,
    );
    final r = calc(
      balance: 120000,
      sources: [weekly],
      bills: const [rent],
      history: const [100000],
    );
    // To tomorrow only: (120000 - 20000 buffer) / 1 = 100000 per day.
    // To May 22: (120000 + 20000 - 90000 - 20000) / 8 = 3750.
    // To Jun 12, the tightest: (120000 + 80000 - 90000 - 20000) / 29 = 3103.
    expect(r.nextIncomeDate, DateTime(2026, 5, 15));
    expect(r.planEndDate, DateTime(2026, 6, 12));
    expect(r.plannedBeyondNextIncome, isTrue);
    expect(r.expectedIncomeMinor, 80000);
    expect(r.billsDue.single.item.name, 'Rent');
    expect(r.safeToSpendTodayMinor, 90000 ~/ 29);
  });

  test('income due tomorrow means one day', () {
    final r = calc(
      sources: [
        payday.copyWith(
          frequency: IncomeFrequency.irregular,
          nextExpectedDate: DateTime(2026, 5, 15),
        ),
      ],
      bills: const [],
    );
    expect(r.daysInPlan, 1);
    expect(r.safeToSpendTodayMinor, 100000 - 24000);
  });
}
