import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'transaction_entry.freezed.dart';
part 'transaction_entry.g.dart';

/// One income or expense. [amountMinor] is always positive; [type] gives
/// the direction. [id] is null until saved.
@freezed
abstract class TransactionEntry with _$TransactionEntry {
  const factory TransactionEntry({
    int? id,
    required TransactionType type,
    required int amountMinor,
    int? categoryId,
    int? sourceId,
    int? recurringItemId,
    String? note,
    required DateTime date,
  }) = _TransactionEntry;

  const TransactionEntry._();

  factory TransactionEntry.fromJson(Map<String, dynamic> json) =>
      _$TransactionEntryFromJson(json);

  bool get isIncome => type == TransactionType.income;

  /// Positive for income, negative for expenses.
  int get signedAmountMinor => isIncome ? amountMinor : -amountMinor;
}
