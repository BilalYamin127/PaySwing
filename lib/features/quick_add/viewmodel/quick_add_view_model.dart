import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/app_failure.dart';
import '../../../core/utils/clock.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money.dart';
import '../../../domain/entities/enums.dart';
import '../../../domain/entities/transaction_entry.dart';
import '../../../domain/providers/app_data_providers.dart';
import '../../../domain/repositories/repository_providers.dart';
import '../../../domain/services/income_schedule.dart';
import '../model/quick_add_options.dart';

part 'quick_add_view_model.freezed.dart';
part 'quick_add_view_model.g.dart';

@freezed
abstract class QuickAddState with _$QuickAddState {
  const factory QuickAddState({
    required TransactionType type,
    @Default('') String amountText,
    int? categoryId,
    int? sourceId,
    @Default('') String note,
    required DateTime date,
    int? editingId,

    /// Kept when editing a bill payment so the link is not lost.
    int? recurringItemId,
    @Default(false) bool isSaving,
    String? error,
  }) = _QuickAddState;

  const QuickAddState._();

  bool get isEditing => editingId != null;
  bool get isIncome => type == TransactionType.income;
}

/// Category and source chips, most-used categories first.
@riverpod
Future<QuickAddOptions> quickAddOptions(Ref ref) async {
  final now = ref.watch(clockProvider)();
  final from = DateUtilsX.addMonths(DateUtilsX.startOfMonth(now), -2);
  final to = DateUtilsX.addDays(DateUtilsX.dateOnly(now), 1);
  final categoriesF = ref.watch(categoriesStreamProvider.future);
  final sourcesF = ref.watch(incomeSourcesStreamProvider.future);
  final settingsF = ref.watch(settingsStreamProvider.future);
  final usageF = ref.watch(expensesByCategoryInRangeProvider(from, to).future);

  final usage = {for (final u in await usageF) u.categoryId: u.count};
  final categories = (await categoriesF).where((c) => !c.isArchived).toList()
    ..sort((a, b) {
      final byUse = (usage[b.id] ?? 0).compareTo(usage[a.id] ?? 0);
      return byUse != 0 ? byUse : a.sortOrder.compareTo(b.sortOrder);
    });
  final settings = await settingsF;
  return QuickAddOptions(
    categories: categories,
    sources: (await sourcesF).where((s) => s.isActive).toList(),
    currencyCode: settings.currencyCode,
    badMonthMode: settings.badMonthMode,
  );
}

/// Adds or edits one transaction. For speed, tapping a category (or income
/// source) with an amount entered saves straight away: open, type, tap.
@riverpod
class QuickAddViewModel extends _$QuickAddViewModel {
  @override
  Future<QuickAddState> build({
    int? editId,
    TransactionType initialType = TransactionType.expense,
  }) async {
    final now = ref.read(clockProvider)();
    if (editId == null) return QuickAddState(type: initialType, date: now);

    final entry = await ref.read(transactionRepositoryProvider).getById(editId);
    if (entry == null) {
      throw const ValidationFailure('This transaction no longer exists.');
    }
    final currency = (await ref.read(settingsStreamProvider.future))
        .currencyCode;
    return QuickAddState(
      type: entry.type,
      amountText: Money.toInputText(entry.amountMinor, currency),
      categoryId: entry.categoryId,
      sourceId: entry.sourceId,
      note: entry.note ?? '',
      date: entry.date,
      editingId: entry.id,
      recurringItemId: entry.recurringItemId,
    );
  }

  void _set(QuickAddState Function(QuickAddState s) change) {
    final current = state.value;
    if (current != null) state = AsyncData(change(current));
  }

  void setType(TransactionType type) =>
      _set((s) => s.copyWith(type: type, error: null));
  void setAmountText(String text) =>
      _set((s) => s.copyWith(amountText: text, error: null));
  void setNote(String note) => _set((s) => s.copyWith(note: note));
  void setDate(DateTime date) => _set((s) => s.copyWith(date: date));
  void selectCategory(int? id) =>
      _set((s) => s.copyWith(categoryId: id, error: null));
  void selectSource(int? id) =>
      _set((s) => s.copyWith(sourceId: id, error: null));

  /// Selects [categoryId] and saves if an amount is entered.
  Future<bool> saveWithCategory(int? categoryId) {
    selectCategory(categoryId);
    return save();
  }

  /// Selects [sourceId] (null = other income) and saves.
  Future<bool> saveWithSource(int? sourceId) {
    selectSource(sourceId);
    return save();
  }

  /// Returns true when saved. On failure, [QuickAddState.error] explains why.
  Future<bool> save() async {
    final s = state.value;
    if (s == null || s.isSaving) return false;
    final options = await ref.read(quickAddOptionsProvider.future);
    final amount = Money.parse(s.amountText, options.currencyCode);
    if (amount == null || amount == 0) {
      _set((s) => s.copyWith(error: 'Enter an amount first.'));
      return false;
    }
    _set((s) => s.copyWith(isSaving: true, error: null));
    try {
      final entry = TransactionEntry(
        id: s.editingId,
        type: s.type,
        amountMinor: amount,
        categoryId: s.isIncome ? null : s.categoryId,
        sourceId: s.isIncome ? s.sourceId : null,
        recurringItemId: s.isIncome ? null : s.recurringItemId,
        note: s.note,
        date: s.date,
      );
      final source = options.sources
          .where((x) => x.id == entry.sourceId)
          .firstOrNull;
      if (s.isEditing) {
        await ref.read(transactionRepositoryProvider).update(entry);
      } else if (source != null) {
        // A payment from a known source moves its next expected date on.
        await ref
            .read(incomeSourceRepositoryProvider)
            .recordPayment(
              entry,
              source: source,
              nextExpectedDate: IncomeSchedule.nextExpectedAfterPayment(
                source,
                entry.date,
              ),
            );
      } else {
        await ref.read(transactionRepositoryProvider).add(entry);
      }
      return true;
    } catch (e) {
      if (ref.mounted) _set((s) => s.copyWith(error: userMessageFor(e)));
      return false;
    } finally {
      if (ref.mounted) _set((s) => s.copyWith(isSaving: false));
    }
  }
}
