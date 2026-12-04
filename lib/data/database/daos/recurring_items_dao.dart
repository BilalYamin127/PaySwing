import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/recurring_items_table.dart';
import '../tables/transactions_table.dart';

part 'recurring_items_dao.g.dart';

@DriftAccessor(tables: [RecurringItems, Transactions])
class RecurringItemsDao extends DatabaseAccessor<AppDatabase>
    with _$RecurringItemsDaoMixin {
  RecurringItemsDao(super.attachedDatabase);

  Stream<List<RecurringItemRow>> watchAll({required bool activeOnly}) =>
      (select(recurringItems)
            ..where((r) => activeOnly ? r.isActive : const Constant(true))
            ..orderBy([(r) => OrderingTerm.asc(r.name)]))
          .watch();

  Future<List<RecurringItemRow>> getAll() => select(recurringItems).get();

  Future<RecurringItemRow?> getById(int id) =>
      (select(recurringItems)..where((r) => r.id.equals(id))).getSingleOrNull();

  Future<int> insertOne(RecurringItemsCompanion r) =>
      into(recurringItems).insert(r);

  Future<bool> updateOne(RecurringItemsCompanion r) =>
      update(recurringItems).replace(r);

  Future<int> deleteById(int id) =>
      (delete(recurringItems)..where((r) => r.id.equals(id))).go();

  /// Inserts the payment and advances the last paid date in one transaction.
  Future<void> markPaid({
    required int itemId,
    required DateTime dueDate,
    required TransactionsCompanion payment,
  }) => transaction(() async {
    await into(transactions).insert(payment);
    await (update(recurringItems)..where((r) => r.id.equals(itemId))).write(
      RecurringItemsCompanion(lastPaidDueDate: Value(dueDate)),
    );
  });
}
