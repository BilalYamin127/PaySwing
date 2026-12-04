import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../viewmodel/home_view_model.dart';
import 'explain_sheet.dart';

/// The one big number: what is still safe to spend today.
class SafeToSpendCard extends StatelessWidget {
  const SafeToSpendCard({super.key, required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final currency = state.settings.currencyCode;
    final summary = state.summary;
    final big = Money.format(state.leftTodayMinor, currency);
    final days = summary.daysInPlan;
    final until = summary.plannedBeyondNextIncome
        ? 'Planned to ${Fmt.day(summary.planEndDate)} so bills are covered'
        : '$days ${days == 1 ? 'day' : 'days'} until '
              '${summary.nextIncomeKnown ? Fmt.day(summary.nextIncomeDate) : 'income'}';

    final String detail;
    if (state.overspentTodayMinor > 0) {
      detail =
          'Over by ${Money.format(state.overspentTodayMinor, currency)} today';
    } else if (state.spentTodayMinor > 0) {
      detail =
          'Spent ${Money.format(state.spentTodayMinor, currency)} of '
          '${Money.format(state.dailyAllowanceMinor, currency)} today';
    } else {
      detail = 'Nothing spent yet today';
    }

    return Card(
      color: scheme.primaryContainer,
      child: InkWell(
        onTap: () => showExplainSheet(context, state),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 12, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Safe to spend today',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'How this is worked out',
                    icon: const Icon(Icons.info_outline),
                    color: scheme.onPrimaryContainer,
                    onPressed: () => showExplainSheet(context, state),
                  ),
                ],
              ),
              Semantics(
                label: 'Safe to spend today: $big',
                excludeSemantics: true,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    big,
                    style: theme.textTheme.displayLarge?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                detail,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: state.overspentTodayMinor > 0
                      ? scheme.error
                      : scheme.onPrimaryContainer,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                until,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onPrimaryContainer.withValues(alpha: 0.8),
                ),
              ),
              if (summary.shortfallMinor > 0) ...[
                const SizedBox(height: 12),
                _ShortfallNote(
                  text:
                      'You are ${Money.format(summary.shortfallMinor, currency)} '
                      'short of covering bills and your buffer.',
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ShortfallNote extends StatelessWidget {
  const _ShortfallNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.errorContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: scheme.onErrorContainer),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: TextStyle(color: scheme.onErrorContainer)),
          ),
        ],
      ),
    );
  }
}
