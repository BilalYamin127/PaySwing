import '../../core/utils/date_utils.dart';
import '../entities/enums.dart';
import '../entities/recurring_item.dart';

/// One due date of a bill.
class BillOccurrence {
  const BillOccurrence(this.item, this.dueDate);

  final RecurringItem item;
  final DateTime dueDate;

  bool isOverdue(DateTime today) =>
      dueDate.isBefore(DateUtilsX.dateOnly(today));

  @override
  bool operator ==(Object other) =>
      other is BillOccurrence && other.item == item && other.dueDate == dueDate;

  @override
  int get hashCode => Object.hash(item, dueDate);

  @override
  String toString() => 'BillOccurrence(${item.name}, $dueDate)';
}

/// Works out when bills fall due.
///
/// A bill occurrence counts as unpaid when it is after the bill's last paid
/// due date. Unpaid occurrences more than [overdueWindowDays] in the past
/// are ignored: we assume they were handled outside the app (this also
/// stops a newly added bill from showing months of "overdue" history).
abstract final class BillSchedule {
  static const overdueWindowDays = 7;

  /// The first due date on or after [date].
  static DateTime firstOnOrAfter(RecurringItem item, DateTime date) {
    final d = DateUtilsX.dateOnly(date);
    switch (item.frequency) {
      case BillFrequency.weekly:
        final diff = (item.dueDay - d.weekday) % 7;
        return DateUtilsX.addDays(d, diff);
      case BillFrequency.monthly:
        final c = DateUtilsX.clampedDate(d.year, d.month, item.dueDay);
        return c.isBefore(d)
            ? DateUtilsX.clampedDate(d.year, d.month + 1, item.dueDay)
            : c;
      case BillFrequency.yearly:
        final month = item.dueMonth ?? 1;
        final c = DateUtilsX.clampedDate(d.year, month, item.dueDay);
        return c.isBefore(d)
            ? DateUtilsX.clampedDate(d.year + 1, month, item.dueDay)
            : c;
    }
  }

  /// All due dates with `from <= date < toExclusive`.
  static List<DateTime> occurrences(
    RecurringItem item,
    DateTime from,
    DateTime toExclusive,
  ) {
    final result = <DateTime>[];
    var next = firstOnOrAfter(item, from);
    while (next.isBefore(toExclusive)) {
      result.add(next);
      next = firstOnOrAfter(item, DateUtilsX.addDays(next, 1));
    }
    return result;
  }

  /// Earliest date an unpaid occurrence can have, given [today].
  static DateTime unpaidWindowStart(RecurringItem item, DateTime today) {
    var start = DateUtilsX.addDays(
      DateUtilsX.dateOnly(today),
      -overdueWindowDays,
    );
    final lastPaid = item.lastPaidDueDate;
    if (lastPaid != null && !lastPaid.isBefore(start)) {
      start = DateUtilsX.addDays(DateUtilsX.dateOnly(lastPaid), 1);
    }
    return start;
  }

  /// Unpaid occurrences before [toExclusive], oldest first.
  static List<BillOccurrence> unpaidBefore(
    RecurringItem item,
    DateTime today,
    DateTime toExclusive,
  ) => [
    for (final d in occurrences(
      item,
      unpaidWindowStart(item, today),
      toExclusive,
    ))
      BillOccurrence(item, d),
  ];

  /// The next occurrence still to be paid (may be overdue).
  static BillOccurrence nextUnpaid(RecurringItem item, DateTime today) =>
      BillOccurrence(
        item,
        firstOnOrAfter(item, unpaidWindowStart(item, today)),
      );

  /// Average cost per month, used for totals on the Bills screen.
  static int monthlyEquivalentMinor(RecurringItem item) =>
      switch (item.frequency) {
        BillFrequency.weekly => item.amountMinor * 52 ~/ 12,
        BillFrequency.monthly => item.amountMinor,
        BillFrequency.yearly => item.amountMinor ~/ 12,
      };
}
