import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'totals.freezed.dart';

/// Sum of one transaction type within one calendar month.
@freezed
abstract class MonthTotal with _$MonthTotal {
  const factory MonthTotal({
    required int year,
    required int month,
    required TransactionType type,
    required int totalMinor,
  }) = _MonthTotal;
}

/// Sum of expenses for one category in a period. [categoryId] is null for
/// uncategorised spending.
@freezed
abstract class CategoryTotal with _$CategoryTotal {
  const factory CategoryTotal({
    int? categoryId,
    required int totalMinor,
    required int count,
  }) = _CategoryTotal;
}
