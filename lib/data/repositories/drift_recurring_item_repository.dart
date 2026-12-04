import '../../core/utils/date_utils.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/recurring_item.dart';
import '../../domain/entities/transaction_entry.dart';
import '../../domain/repositories/recurring_item_repository.dart';
import '../database/daos/recurring_items_dao.dart';
import '../models/mappers.dart';
import 'storage_guard.dart';
import 'validators.dart';

class DriftRecurringItemRepository implements RecurringItemRepository {
  DriftRecurringItemRepository(this._dao);

  final RecurringItemsDao _dao;

  @override
  Stream<List<RecurringItem>> watchAll({bool activeOnly = false}) => _dao
      .watchAll(activeOnly: activeOnly)
      .map((rows) => rows.map((r) => r.toEntity()).toList())
      .guarded();

  @override
  Future<List<RecurringItem>> getAll() => guardStorage(
    () async => (await _dao.getAll()).map((r) => r.toEntity()).toList(),
  );

  @override
  Future<RecurringItem?> getById(int id) =>
      guardStorage(() async => (await _dao.getById(id))?.toEntity());

  @override
  Future<int> add(RecurringItem item) => guardStorage(
    () => _dao.insertOne(_validated(item).copyWith(id: null).toCompanion()),
  );

  @override
  Future<void> update(RecurringItem item) => guardStorage(() async {
    Validators.requireId(item.id);
    await _dao.updateOne(_validated(item).toCompanion());
  });

  @override
  Future<void> delete(int id) => guardStorage(() => _dao.deleteById(id));

  @override
  Future<void> markPaid(
    RecurringItem item, {
    required DateTime dueDate,
    required DateTime paidOn,
    int? amountMinor,
  }) => guardStorage(() async {
    Validators.requireId(item.id);
    final amount = amountMinor ?? item.amountMinor;
    Validators.positiveAmount(amount);
    final payment = TransactionEntry(
      type: TransactionType.expense,
      amountMinor: amount,
      categoryId: item.categoryId,
      recurringItemId: item.id,
      note: item.name,
      date: paidOn,
    );
    await _dao.markPaid(
      itemId: item.id!,
      dueDate: DateUtilsX.dateOnly(dueDate),
      payment: payment.toCompanion(),
    );
  });

  RecurringItem _validated(RecurringItem i) {
    Validators.nonNegativeAmount(i.amountMinor);
    Validators.dueDay(i.frequency, i.dueDay, i.dueMonth);
    return i.copyWith(
      name: Validators.name(i.name),
      dueMonth: i.frequency == BillFrequency.yearly ? i.dueMonth : null,
    );
  }
}
