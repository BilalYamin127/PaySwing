import '../../../domain/entities/category.dart';

/// Spending in one category this month next to the previous month.
class CategoryComparison {
  const CategoryComparison({
    required this.category,
    required this.thisMonthMinor,
    required this.lastMonthMinor,
  });

  /// Null for uncategorised spending.
  final Category? category;
  final int thisMonthMinor;
  final int lastMonthMinor;

  int get changeMinor => thisMonthMinor - lastMonthMinor;
}
