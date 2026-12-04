import '../../../domain/entities/income_source.dart';

class SourceView {
  const SourceView({required this.source, required this.nextDate});

  final IncomeSource source;

  /// Next expected payment on or after today, if known.
  final DateTime? nextDate;
}

class MonthIncome {
  const MonthIncome({required this.month, required this.amountMinor});

  /// First day of the month.
  final DateTime month;
  final int amountMinor;
}
