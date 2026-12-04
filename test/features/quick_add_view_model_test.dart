import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/income_source.dart';
import 'package:payswing/domain/entities/transaction_entry.dart';
import 'package:payswing/domain/repositories/repository_providers.dart';
import 'package:payswing/features/quick_add/viewmodel/quick_add_view_model.dart';

import '../helpers/test_container.dart';

void main() {
  late TestApp app;
  setUp(() => app = createTestApp());

  Future<QuickAddViewModel> open({
    int? editId,
    TransactionType type = TransactionType.expense,
  }) async {
    final provider = quickAddViewModelProvider(
      editId: editId,
      initialType: type,
    );
    app.listen(provider);
    app.listen(quickAddOptionsProvider);
    await app.read(provider.future);
    await app.read(quickAddOptionsProvider.future);
    return app.read(provider.notifier);
  }

  QuickAddState stateOf({
    int? editId,
    TransactionType type = TransactionType.expense,
  }) => app
      .read(quickAddViewModelProvider(editId: editId, initialType: type))
      .value!;

  test('type an amount and tap a category saves an expense', () async {
    final vm = await open();
    final groceries = (await app.read(quickAddOptionsProvider.future))
        .categories
        .first;
    vm.setAmountText('12.50');
    expect(await vm.saveWithCategory(groceries.id), isTrue);
    final saved =
        (await app.read(transactionRepositoryProvider).getAll()).single;
    expect(saved.amountMinor, 1250);
    expect(saved.type, TransactionType.expense);
    expect(saved.categoryId, groceries.id);
    expect(saved.date, testNow);
  });

  test('tapping a category without an amount shows an error', () async {
    final vm = await open();
    expect(await vm.saveWithCategory(1), isFalse);
    expect(stateOf().error, 'Enter an amount first.');
    expect(stateOf().categoryId, 1);
    expect(await app.read(transactionRepositoryProvider).getAll(), isEmpty);
  });

  test('income from a source moves its next expected date', () async {
    final sourceId = await app
        .read(incomeSourceRepositoryProvider)
        .add(
          IncomeSource(
            name: 'Clients',
            expectedAmountMinor: 100000,
            frequency: IncomeFrequency.monthly,
            nextExpectedDate: DateTime(2026, 5, 14),
          ),
        );
    final vm = await open(type: TransactionType.income);
    vm.setAmountText('950');
    expect(await vm.saveWithSource(sourceId), isTrue);
    final tx = (await app.read(transactionRepositoryProvider).getAll()).single;
    expect(tx.type, TransactionType.income);
    expect(tx.sourceId, sourceId);
    expect(tx.categoryId, isNull);
    final source =
        (await app.read(incomeSourceRepositoryProvider).getAll()).single;
    expect(source.nextExpectedDate, DateTime(2026, 6, 14));
  });

  test('other income without a source is saved as plain income', () async {
    final vm = await open(type: TransactionType.income);
    vm.setAmountText('40');
    expect(await vm.saveWithSource(null), isTrue);
    expect(
      (await app.read(transactionRepositoryProvider).getAll()).single.sourceId,
      isNull,
    );
  });

  test('editing loads the transaction and saves changes in place', () async {
    final id = await app
        .read(transactionRepositoryProvider)
        .add(
          TransactionEntry(
            type: TransactionType.expense,
            amountMinor: 1205,
            categoryId: 2,
            note: 'Taxi',
            date: DateTime(2026, 5, 10, 12),
          ),
        );
    final vm = await open(editId: id);
    final s = stateOf(editId: id);
    expect(s.isEditing, isTrue);
    expect(s.amountText, '12.05');
    expect(s.note, 'Taxi');
    vm
      ..setAmountText('15')
      ..setNote('Taxi home');
    expect(await vm.save(), isTrue);
    final all = await app.read(transactionRepositoryProvider).getAll();
    expect(all.single.id, id);
    expect(all.single.amountMinor, 1500);
    expect(all.single.note, 'Taxi home');
    expect(all.single.date, DateTime(2026, 5, 10, 12));
  });

  test('switching type clears the error', () async {
    final vm = await open();
    await vm.save();
    expect(stateOf().error, isNotNull);
    vm.setType(TransactionType.income);
    expect(stateOf().error, isNull);
    expect(stateOf().isIncome, isTrue);
  });

  test('most used categories come first', () async {
    final repo = app.read(transactionRepositoryProvider);
    for (var i = 0; i < 3; i++) {
      await repo.add(
        TransactionEntry(
          type: TransactionType.expense,
          amountMinor: 100,
          categoryId: 7,
          date: testNow,
        ),
      );
    }
    await open();
    expect(
      (await app.read(quickAddOptionsProvider.future)).categories.first.id,
      7,
    );
  });
}
