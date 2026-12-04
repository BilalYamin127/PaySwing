import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/income_source.dart';
import 'package:payswing/domain/entities/transaction_entry.dart';
import 'package:payswing/domain/repositories/repository_providers.dart';
import 'package:payswing/features/income/viewmodel/income_view_model.dart';

import '../helpers/test_container.dart';

void main() {
  late TestApp app;
  setUp(() => app = createTestApp());

  Future<IncomeState> income() async {
    app.listen(incomeViewModelProvider);
    await settle();
    return app.read(incomeViewModelProvider.future);
  }

  final clients = IncomeSource(
    name: 'Clients',
    expectedAmountMinor: 200000,
    frequency: IncomeFrequency.monthly,
    nextExpectedDate: DateTime(2026, 5, 28),
  );
  final driving = IncomeSource(
    name: 'Driving',
    expectedAmountMinor: 25000,
    frequency: IncomeFrequency.weekly,
    nextExpectedDate: DateTime(2026, 5, 15),
  );

  test('lists sources by next date with a 30 day forecast', () async {
    final vm = app.read(incomeViewModelProvider.notifier);
    await income();
    expect(await vm.save(clients), isNull);
    expect(await vm.save(driving), isNull);
    await vm.save(
      const IncomeSource(
        name: 'Old job',
        frequency: IncomeFrequency.monthly,
        isActive: false,
      ),
    );
    final s = await income();
    expect(s.sources.map((v) => v.source.name), [
      'Driving',
      'Clients',
      'Old job',
    ]);
    expect(s.sources.first.nextDate, DateTime(2026, 5, 15));
    expect(s.sources.last.nextDate, isNull);
    // Driving 5x (15, 22, 29 May, 5, 12 Jun) + clients once.
    expect(s.forecast.expectedTotalMinor, 25000 * 5 + 200000);
  });

  test('history covers six months including this one', () async {
    final tx = app.read(transactionRepositoryProvider);
    await tx.add(
      TransactionEntry(
        type: TransactionType.income,
        amountMinor: 1000,
        date: DateTime(2026, 3, 5),
      ),
    );
    await tx.add(
      TransactionEntry(
        type: TransactionType.income,
        amountMinor: 2000,
        date: DateTime(2026, 5, 2),
      ),
    );
    await tx.add(
      TransactionEntry(
        type: TransactionType.expense,
        amountMinor: 999,
        date: DateTime(2026, 5, 3),
      ),
    );
    final s = await income();
    expect(s.history.map((m) => m.month.month), [12, 1, 2, 3, 4, 5]);
    expect(s.history.map((m) => m.amountMinor), [0, 0, 0, 1000, 0, 2000]);
    expect(s.forecast.recentMonthlyIncomeMinor, [0, 1000, 0]);
  });

  test('recordPayment saves income and advances the source', () async {
    await app.read(incomeSourceRepositoryProvider).add(clients);
    final source = (await income()).sources.single.source;
    final error = await app
        .read(incomeViewModelProvider.notifier)
        .recordPayment(
          source,
          amountMinor: 185000,
          receivedOn: DateTime(2026, 5, 27),
        );
    expect(error, isNull);
    final s = await income();
    expect(s.sources.single.nextDate, DateTime(2026, 6, 28));
    final payment =
        (await app.read(transactionRepositoryProvider).getAll()).single;
    expect(payment.amountMinor, 185000);
    expect(payment.sourceId, source.id);
  });

  test('delete removes the source', () async {
    await app.read(incomeSourceRepositoryProvider).add(clients);
    final source = (await income()).sources.single.source;
    await app.read(incomeViewModelProvider.notifier).delete(source.id!);
    expect((await income()).sources, isEmpty);
  });
}
