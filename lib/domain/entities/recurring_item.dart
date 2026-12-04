import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'recurring_item.freezed.dart';
part 'recurring_item.g.dart';

/// A bill or other recurring expense. See [BillFrequency] for how [dueDay]
/// and [dueMonth] are read.
@freezed
abstract class RecurringItem with _$RecurringItem {
  const factory RecurringItem({
    int? id,
    required String name,
    required int amountMinor,
    required BillFrequency frequency,
    required int dueDay,
    int? dueMonth,
    int? categoryId,
    @Default(true) bool isEssential,
    @Default(true) bool reminderEnabled,
    DateTime? lastPaidDueDate,
    @Default(true) bool isActive,
  }) = _RecurringItem;

  factory RecurringItem.fromJson(Map<String, dynamic> json) =>
      _$RecurringItemFromJson(json);
}
