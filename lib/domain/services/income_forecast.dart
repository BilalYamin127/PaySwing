import 'dart:math' as math;

import '../../core/utils/date_utils.dart';
import '../entities/income_source.dart';
import 'income_schedule.dart';

class ExpectedPayment {
  const ExpectedPayment(this.source, this.date);

  final IncomeSource source;
  final DateTime date;

  int get amountMinor => source.expectedAmountMinor;
}

/// A simple forecast: what the sources say is coming in the next [days]
/// days, next to the range of the last few months for a reality check.
class IncomeForecast {
  const IncomeForecast({
    required this.upcoming,
    required this.days,
    required this.recentMonthlyIncomeMinor,
  });

  final List<ExpectedPayment> upcoming;
  final int days;

  /// Income of the last complete months, oldest first.
  final List<int> recentMonthlyIncomeMinor;

  int get expectedTotalMinor => upcoming.fold(0, (s, p) => s + p.amountMinor);

  Iterable<int> get _withIncome => recentMonthlyIncomeMinor.where((v) => v > 0);
  bool get hasHistory => _withIncome.isNotEmpty;
  int? get lowestMonthMinor => hasHistory ? _withIncome.reduce(math.min) : null;
  int? get highestMonthMinor =>
      hasHistory ? _withIncome.reduce(math.max) : null;
  int? get averageMonthMinor => hasHistory
      ? _withIncome.fold(0, (s, v) => s + v) ~/ _withIncome.length
      : null;

  static IncomeForecast build({
    required List<IncomeSource> sources,
    required List<int> recentMonthlyIncomeMinor,
    required DateTime now,
    int days = 30,
  }) {
    final from = DateUtilsX.dateOnly(now);
    final to = DateUtilsX.addDays(from, days + 1);
    final upcoming = [
      for (final s in sources)
        for (final d in IncomeSchedule.occurrences(s, from, to))
          ExpectedPayment(s, d),
    ]..sort((a, b) => a.date.compareTo(b.date));
    return IncomeForecast(
      upcoming: upcoming,
      days: days,
      recentMonthlyIncomeMinor: recentMonthlyIncomeMinor,
    );
  }
}
