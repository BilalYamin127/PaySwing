import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../model/income_models.dart';

/// Simple bar chart of monthly income. The current month is drawn lighter
/// because it is not finished.
class IncomeHistoryChart extends StatelessWidget {
  const IncomeHistoryChart({
    super.key,
    required this.history,
    required this.currencyCode,
  });

  final List<MonthIncome> history;
  final String currencyCode;

  static const _barAreaHeight = 120.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final maxValue = history.fold(0, (m, h) => math.max(m, h.amountMinor));
    final summary = history
        .map(
          (h) =>
              '${Fmt.monthShort(h.month)} ${Money.format(h.amountMinor, currencyCode)}',
        )
        .join(', ');

    return Semantics(
      label: 'Monthly income: $summary',
      excludeSemantics: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final (i, h) in history.indexed)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  children: [
                    Text(
                      Money.format(h.amountMinor, currencyCode, compact: true),
                      style: theme.textTheme.labelSmall,
                      maxLines: 1,
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: _barAreaHeight,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: FractionallySizedBox(
                          heightFactor: maxValue == 0
                              ? 0.02
                              : math.max(0.02, h.amountMinor / maxValue),
                          child: Container(
                            decoration: BoxDecoration(
                              color: i == history.length - 1
                                  ? scheme.primary.withValues(alpha: 0.45)
                                  : scheme.primary,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(6),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      Fmt.monthShort(h.month),
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
