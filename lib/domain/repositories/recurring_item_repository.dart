import '../entities/recurring_item.dart';

abstract interface class RecurringItemRepository {
  Stream<List<RecurringItem>> watchAll({bool activeOnly = false});
  Future<List<RecurringItem>> getAll();
  Future<RecurringItem?> getById(int id);
  Future<int> add(RecurringItem item);
  Future<void> update(RecurringItem item);
  Future<void> delete(int id);

  /// Records the occurrence due on [dueDate] as paid: saves an expense for
  /// [amountMinor] (defaults to the bill amount) dated [paidOn] and moves
  /// the bill's last paid date forward. Both happen atomically.
  Future<void> markPaid(
    RecurringItem item, {
    required DateTime dueDate,
    required DateTime paidOn,
    int? amountMinor,
  });
}
