import '../../../domain/entities/category.dart';
import '../../../domain/entities/income_source.dart';

/// Choices offered on the quick add screen.
class QuickAddOptions {
  const QuickAddOptions({
    required this.categories,
    required this.sources,
    required this.currencyCode,
    required this.badMonthMode,
  });

  /// Non-archived categories, most used first.
  final List<Category> categories;

  /// Active income sources.
  final List<IncomeSource> sources;
  final String currencyCode;
  final bool badMonthMode;
}
