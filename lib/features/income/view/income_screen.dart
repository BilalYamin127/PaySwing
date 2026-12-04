import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/app_shell.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/state_views.dart';
import '../model/income_models.dart';
import '../viewmodel/income_view_model.dart';
import 'income_history_chart.dart';
import 'income_labels.dart';
import 'record_payment_dialog.dart';
import 'source_editor_sheet.dart';

class IncomeScreen extends ConsumerWidget {
  const IncomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final income = ref.watch(incomeViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Income'),
        actions: [
          IconButton(
            tooltip: 'Add income source',
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => showSourceEditor(context),
          ),
          const SettingsAction(),
        ],
      ),
      body: AsyncValueView(
        value: income,
        onRetry: () => ref.invalidate(incomeViewModelProvider),
        isEmpty: (s) =>
            s.sources.isEmpty && s.history.every((m) => m.amountMinor == 0),
        empty: EmptyView(
          icon: Icons.payments_outlined,
          title: 'Where does your money come from?',
          message:
              'Add clients, shifts, shop sales or any other income and when '
              'you expect it next. PaySwing uses the next date to plan your days.',
          actionLabel: 'Add income source',
          onAction: () => showSourceEditor(context),
        ),
        data: (s) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
          children: [
            _ForecastCard(state: s),
            const SectionHeader('Last 6 months'),
            PaddedCard(
              child: IncomeHistoryChart(
                history: s.history,
                currencyCode: s.currencyCode,
              ),
            ),
            SectionHeader(
              'Sources',
              trailing: TextButton.icon(
                onPressed: () => showSourceEditor(context),
                icon: const Icon(Icons.add),
                label: const Text('Add'),
              ),
            ),
            if (s.sources.isEmpty)
              const PaddedCard(
                child: Text('No sources yet. Add one to forecast your income.'),
              )
            else
              Card(
                child: Column(
                  children: [
                    for (final v in s.sources) _SourceTile(view: v, state: s),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ForecastCard extends StatelessWidget {
  const _ForecastCard({required this.state});

  final IncomeState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final f = state.forecast;
    final c = state.currencyCode;
    String m(int v) => Money.format(v, c);
    final onCard = scheme.onPrimaryContainer;

    return Card(
      color: scheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Expected in the next ${f.days} days',
              style: theme.textTheme.titleMedium?.copyWith(color: onCard),
            ),
            const SizedBox(height: 4),
            Text(
              m(f.expectedTotalMinor),
              style: theme.textTheme.displaySmall?.copyWith(
                color: onCard,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            if (f.upcoming.isEmpty)
              Text(
                'No dated income coming up. Add a next expected date to a source.',
                style: TextStyle(color: onCard),
              )
            else
              for (final p in f.upcoming.take(4))
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${Fmt.day(p.date)} · ${p.source.name}',
                          style: TextStyle(color: onCard),
                        ),
                      ),
                      Text(m(p.amountMinor), style: TextStyle(color: onCard)),
                    ],
                  ),
                ),
            if (f.upcoming.length > 4)
              Text(
                '+ ${f.upcoming.length - 4} more',
                style: TextStyle(color: onCard),
              ),
            const Divider(height: 24),
            Text(
              f.hasHistory
                  ? 'Your last months ranged from ${m(f.lowestMonthMinor!)} to '
                        '${m(f.highestMonthMinor!)} (average ${m(f.averageMonthMinor!)}). '
                        'PaySwing only counts income once it arrives.'
                  : 'Once you record income, your recent range shows here.',
              style: theme.textTheme.bodyMedium?.copyWith(color: onCard),
            ),
          ],
        ),
      ),
    );
  }
}

class _SourceTile extends ConsumerWidget {
  const _SourceTile({required this.view, required this.state});

  final SourceView view;
  final IncomeState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = view.source;
    final next = view.nextDate;
    final parts = [
      incomeFrequencyLabel(s.frequency),
      if (s.expectedAmountMinor > 0)
        'about ${Money.format(s.expectedAmountMinor, state.currencyCode)}',
    ];
    final subtitle = !s.isActive
        ? 'Paused'
        : next == null
        ? '${parts.join(' · ')}\nNo next date set'
        : '${parts.join(' · ')}\nNext: ${Fmt.day(next)} (${Fmt.relativeTo(next, state.today)})';
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        child: const Icon(Icons.payments_outlined),
      ),
      title: Text(s.name),
      subtitle: Text(subtitle),
      isThreeLine: s.isActive,
      trailing: s.isActive
          ? TextButton(
              onPressed: () =>
                  showRecordPaymentDialog(context, ref, s, state.currencyCode),
              child: const Text('Got paid'),
            )
          : null,
      onTap: () => showSourceEditor(context, source: s),
    );
  }
}
