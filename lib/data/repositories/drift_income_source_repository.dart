import '../../domain/entities/enums.dart';
import '../../domain/entities/income_source.dart';
import '../../domain/entities/transaction_entry.dart';
import '../../domain/repositories/income_source_repository.dart';
import '../../core/errors/app_failure.dart';
import '../database/daos/income_sources_dao.dart';
import '../models/mappers.dart';
import 'storage_guard.dart';
import 'validators.dart';

class DriftIncomeSourceRepository implements IncomeSourceRepository {
  DriftIncomeSourceRepository(this._dao);

  final IncomeSourcesDao _dao;

  @override
  Stream<List<IncomeSource>> watchAll({bool activeOnly = false}) => _dao
      .watchAll(activeOnly: activeOnly)
      .map((rows) => rows.map((r) => r.toEntity()).toList())
      .guarded();

  @override
  Future<List<IncomeSource>> getAll() => guardStorage(
    () async => (await _dao.getAll()).map((r) => r.toEntity()).toList(),
  );

  @override
  Future<int> add(IncomeSource source) => guardStorage(
    () => _dao.insertOne(_validated(source).copyWith(id: null).toCompanion()),
  );

  @override
  Future<void> update(IncomeSource source) => guardStorage(() async {
    Validators.requireId(source.id);
    await _dao.updateOne(_validated(source).toCompanion());
  });

  @override
  Future<void> delete(int id) => guardStorage(() => _dao.deleteById(id));

  @override
  Future<int> recordPayment(
    TransactionEntry payment, {
    required IncomeSource source,
    required DateTime? nextExpectedDate,
  }) => guardStorage(() async {
    Validators.requireId(source.id);
    Validators.positiveAmount(payment.amountMinor);
    if (payment.type != TransactionType.income) {
      throw const ValidationFailure('A payment must be income.');
    }
    return _dao.recordPayment(
      payment: payment
          .copyWith(
            id: null,
            sourceId: source.id,
            note: Validators.note(payment.note),
          )
          .toCompanion(),
      sourceId: source.id!,
      nextExpectedDate: nextExpectedDate,
    );
  });

  IncomeSource _validated(IncomeSource s) {
    Validators.nonNegativeAmount(s.expectedAmountMinor);
    return s.copyWith(name: Validators.name(s.name));
  }
}
