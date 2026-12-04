import 'package:drift/drift.dart';

import '../../../domain/entities/enums.dart';
import '../app_database.dart';
import '../tables/transactions_table.dart';

part 'transactions_dao.g.dart';

typedef MonthTotalRow = ({
  int year,
  int month,
  TransactionType type,
  int total,
});
typedef CategoryTotalRow = ({int? categoryId, int total, int count});

@DriftAccessor(tables: [Transactions])
class TransactionsDao extends DatabaseAccessor<AppDatabase>
    with _$TransactionsDaoMixin {
  TransactionsDao(super.attachedDatabase);

  Expression<bool> _inRange(
    $TransactionsTable t,
    DateTime start,
    DateTime end,
  ) => t.date.isBiggerOrEqualValue(start) & t.date.isSmallerThanValue(end);

  Stream<List<TransactionRow>> watchInRange(DateTime start, DateTime end) =>
      (select(transactions)
            ..where((t) => _inRange(t, start, end))
            ..orderBy([
              (t) => OrderingTerm.desc(t.date),
              (t) => OrderingTerm.desc(t.id),
            ]))
          .watch();

  Stream<List<TransactionRow>> watchRecent(int limit) =>
      (select(transactions)
            ..orderBy([
              (t) => OrderingTerm.desc(t.date),
              (t) => OrderingTerm.desc(t.id),
            ])
            ..limit(limit))
          .watch();

  Stream<int> watchNetTotal() => customSelect(
    "SELECT COALESCE(SUM(CASE WHEN type = 'income' THEN amount_minor "
    'ELSE -amount_minor END), 0) AS net FROM transactions',
    readsFrom: {transactions},
  ).watchSingle().map((row) => row.read<int>('net'));

  /// Groups by local calendar month. Dates are stored as unix seconds.
  Stream<List<MonthTotalRow>> watchMonthlyTotals(
    DateTime start,
    DateTime end,
  ) =>
      customSelect(
        "SELECT CAST(strftime('%Y', date, 'unixepoch', 'localtime') AS INTEGER) AS y, "
        "CAST(strftime('%m', date, 'unixepoch', 'localtime') AS INTEGER) AS m, "
        'type, SUM(amount_minor) AS total FROM transactions '
        'WHERE date >= ? AND date < ? GROUP BY y, m, type ORDER BY y, m',
        variables: [Variable.withDateTime(start), Variable.withDateTime(end)],
        readsFrom: {transactions},
      ).watch().map(
        (rows) => [
          for (final r in rows)
            (
              year: r.read<int>('y'),
              month: r.read<int>('m'),
              type: TransactionType.values.byName(r.read<String>('type')),
              total: r.read<int>('total'),
            ),
        ],
      );

  Stream<List<CategoryTotalRow>> watchExpensesByCategory(
    DateTime start,
    DateTime end,
  ) {
    final total = transactions.amountMinor.sum();
    final count = transactions.id.count();
    final query = selectOnly(transactions)
      ..addColumns([transactions.categoryId, total, count])
      ..where(
        transactions.type.equalsValue(TransactionType.expense) &
            _inRange(transactions, start, end),
      )
      ..groupBy([transactions.categoryId])
      ..orderBy([OrderingTerm.desc(total)]);
    return query.watch().map(
      (rows) => [
        for (final r in rows)
          (
            categoryId: r.read(transactions.categoryId),
            total: r.read(total) ?? 0,
            count: r.read(count) ?? 0,
          ),
      ],
    );
  }

  Future<List<TransactionRow>> getAll() =>
      (select(transactions)..orderBy([(t) => OrderingTerm.asc(t.date)])).get();

  Future<TransactionRow?> getById(int id) =>
      (select(transactions)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> insertOne(TransactionsCompanion entry) =>
      into(transactions).insert(entry);

  Future<bool> updateOne(TransactionsCompanion entry) =>
      update(transactions).replace(entry);

  Future<int> deleteById(int id) =>
      (delete(transactions)..where((t) => t.id.equals(id))).go();
}
