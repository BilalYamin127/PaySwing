import '../../core/utils/date_utils.dart';
import '../entities/enums.dart';
import '../entities/income_source.dart';

/// Works out when income is expected.
abstract final class IncomeSchedule {
  /// Days within which a payment counts as "the expected one" when it
  /// arrives early or late.
  static const matchToleranceDays = 5;

  /// The expected date after [d] for a regular source, or null when the
  /// source has no rhythm.
  static DateTime? step(IncomeFrequency f, DateTime d, [int times = 1]) =>
      switch (f) {
        IncomeFrequency.weekly => DateUtilsX.addDays(d, 7 * times),
        IncomeFrequency.biweekly => DateUtilsX.addDays(d, 14 * times),
        IncomeFrequency.monthly => DateUtilsX.addMonths(d, times),
        IncomeFrequency.irregular => null,
      };

  /// Expected payment dates with `from <= date < toExclusive`.
  ///
  /// Regular sources roll forward from their next expected date. An
  /// irregular source only has its one stated date, and a past date for an
  /// irregular source is ignored (we cannot guess when it will arrive).
  static List<DateTime> occurrences(
    IncomeSource s,
    DateTime from,
    DateTime toExclusive,
  ) {
    final anchor = s.nextExpectedDate;
    if (!s.isActive || anchor == null) return const [];
    final start = DateUtilsX.dateOnly(from);
    final base = DateUtilsX.dateOnly(anchor);
    if (s.frequency == IncomeFrequency.irregular) {
      return !base.isBefore(start) && base.isBefore(toExclusive)
          ? [base]
          : const [];
    }
    final result = <DateTime>[];
    // Step from the anchor (not from the previous result) so monthly dates
    // on the 31st do not drift to the 28th after February.
    for (var k = 0; k < 2000; k++) {
      final d = k == 0 ? base : step(s.frequency, base, k)!;
      if (!d.isBefore(toExclusive)) break;
      if (!d.isBefore(start)) result.add(d);
    }
    return result;
  }

  /// The earliest expected payment strictly after [today], across sources.
  static DateTime? nextIncomeAfter(
    Iterable<IncomeSource> sources,
    DateTime today,
  ) {
    final from = DateUtilsX.addDays(DateUtilsX.dateOnly(today), 1);
    final horizon = DateUtilsX.addMonths(from, 13);
    DateTime? best;
    for (final s in sources) {
      final occ = occurrences(s, from, horizon);
      if (occ.isEmpty) continue;
      if (best == null || occ.first.isBefore(best)) best = occ.first;
    }
    return best;
  }

  /// The next expected date to store after a payment received on
  /// [receivedOn], or the current one when the payment does not match it.
  static DateTime? nextExpectedAfterPayment(
    IncomeSource s,
    DateTime receivedOn,
  ) {
    final current = s.nextExpectedDate;
    if (current == null) return null;
    final received = DateUtilsX.dateOnly(receivedOn);
    final due = DateUtilsX.dateOnly(current);
    final early = DateUtilsX.daysBetween(received, due);
    if (early > matchToleranceDays) return current; // an extra payment
    if (s.frequency == IncomeFrequency.irregular) return null;
    var next = step(s.frequency, due)!;
    var k = 1;
    while (!next.isAfter(received)) {
      k++;
      next = step(s.frequency, due, k)!;
    }
    return next;
  }

  /// Typical income per month from this source.
  static int monthlyEquivalentMinor(IncomeSource s) => switch (s.frequency) {
    IncomeFrequency.weekly => s.expectedAmountMinor * 52 ~/ 12,
    IncomeFrequency.biweekly => s.expectedAmountMinor * 26 ~/ 12,
    IncomeFrequency.monthly ||
    IncomeFrequency.irregular => s.expectedAmountMinor,
  };
}
