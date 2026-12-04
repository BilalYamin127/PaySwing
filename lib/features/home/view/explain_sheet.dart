import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../viewmodel/home_view_model.dart';

/// Shows the sum behind the daily number, line by line.
Future<void> showExplainSheet(BuildContext context, HomeState state) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _ExplainSheet(state: state),
    );

class _ExplainSheet extends StatelessWidget {
  const _ExplainSheet({required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = state.summary;
    final c = state.settings.currencyCode;
    String m(int v) => Money.format(v, c);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('How today is worked out', style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            _Line('Money you have at the start of today', m(s.balanceMinor)),
            if (s.expectedIncomeMinor > 0)
              _Line(
                'Income expected before ${Fmt.shortDay(s.planEndDate)}',
                '+ ${m(s.expectedIncomeMinor)}',
              ),
            _Line(
              'Bills due before ${Fmt.shortDay(s.planEndDate)} (${s.billsDue.length})',
              '− ${m(s.billsDueMinor)}',
            ),
            _Line(
              'Buffer (${state.settings.bufferPercent}% of your lowest recent month)',
              '− ${m(s.bufferTargetMinor)}',
            ),
            const Divider(height: 24),
            _Line(
              'Left for everyday spending',
              m(s.spendableMinor),
              bold: true,
            ),
            _Line(
              'Divided by days until ${Fmt.shortDay(s.planEndDate)}',
              '÷ ${s.daysInPlan}',
            ),
            const Divider(height: 24),
            _Line(
              'Safe to spend each day',
              m(state.dailyAllowanceMinor),
              bold: true,
            ),
            const SizedBox(height: 16),
            if (s.plannedBeyondNextIncome)
              Text(
                'Your next income (${Fmt.day(s.nextIncomeDate)}) does not cover '
                'the bills that follow it, so PaySwing plans further ahead, '
                'counting only the income you expect on the way.',
                style: theme.textTheme.bodyMedium,
              ),
            if (!s.nextIncomeKnown)
              Text(
                'No payday is set, so the money is spread over 30 days.',
                style: theme.textTheme.bodyMedium,
              ),
            if (s.trimmedBills.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Bad month mode leaves out ${s.trimmedBills.length} '
                  'non-essential bills (${m(s.trimmedMinor)}). '
                  'Pause or cancel them if you can.',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            const SizedBox(height: 8),
            Text(
              'The number never goes below zero. It is recalculated every '
              'time you add income, spending or bills.',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.label, this.value, {this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = bold
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.bodyLarge;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: style)),
          const SizedBox(width: 16),
          Text(value, style: style),
        ],
      ),
    );
  }
}
