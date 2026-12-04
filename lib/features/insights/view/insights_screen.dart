import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/app_shell.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/state_views.dart';
import '../model/insights_models.dart';
import '../viewmodel/insights_view_model.dart';

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final insights = ref.watch(insightsViewModelProvider);
    final vm = ref.read(insightsViewModelProvider.notifier);
    final month = ref.watch(insightsMonthProvider);
    final current = insights.value?.isCurrentMonth ?? true;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
        actions: const [SettingsAction()],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: 'Previous month',
                icon: const Icon(Icons.chevron_left),
                onPressed: vm.previousMonth,
              ),
              SizedBox(
                width: 160,
                child: Text(
                  Fmt.month(month),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                tooltip: 'Next month',
                icon: const Icon(Icons.chevron_right),
                onPressed: current ? null : vm.nextMonth,
              ),
            ],
          ),
        ),
      ),
      body: AsyncValueView(
        value: insights,
        onRetry: () => ref.invalidate(insightsViewModelProvider),
        isEmpty: (s) => !s.hasData,
        empty: const EmptyView(
          icon: Icons.insights_outlined,
          title: 'Nothing to compare yet',
          message: 'Add some income and spending and this month will be compared with the last.',
        ),
        data: (s) => _InsightsBody(state: s),
      ),
    );
  }
}

class _InsightsBody extends StatelessWidget {
  const _InsightsBody({required this.state});

  final InsightsState state;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = s.currencyCode;
    final theme = Theme.of(context);
    final prevLabel = Fmt.monthShort(DateTime(s.month.year, s.month.month - 1));
    final maxCategory = s.categories.fold(
      0,
      (m, x) => math.max(m, math.max(x.thisMonthMinor, x.lastMonthMinor)),
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        if (s.isCurrentMonth)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              'This month so far, next to all of $prevLabel.',
              style: theme.textTheme.bodySmall,
            ),
          ),
        Row(
          children: [
            Expanded(
              child: _CompareTile(
                label: 'Income',
                value: s.incomeMinor,
                previous: s.previousIncomeMinor,
                previousLabel: prevLabel,
                currency: c,
                higherIsGood: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CompareTile(
                label: 'Spending',
                value: s.expenseMinor,
                previous: s.previousExpenseMinor,
                previousLabel: prevLabel,
                currency: c,
                higherIsGood: false,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        PaddedCard(
          child: Row(
            children: [
              Expanded(
                child: Text('Left over', style: theme.textTheme.titleMedium),
              ),
              Text(
                Money.format(s.netMinor, c, showSign: true),
                style: theme.textTheme.titleLarge?.copyWith(
                  color: s.netMinor >= 0
                      ? theme.colorScheme.income
                      : theme.colorScheme.error,
                ),
              ),
            ],
          ),
        ),
        if (s.nonEssentialMinor > 0) ...[
          const SizedBox(height: 12),
          PaddedCard(
            color: theme.colorScheme.warning.withValues(alpha: 0.14),
            child: Row(
              children: [
                Icon(Icons.shield_outlined, color: theme.colorScheme.warning),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${Money.format(s.nonEssentialMinor, c)} went on non-essentials '
                    'this month. In a bad month, this is where to trim first.',
                  ),
                ),
              ],
            ),
          ),
        ],
        const SectionHeader('Spending by category'),
        if (s.categories.isEmpty)
          const PaddedCard(
            child: Text('No spending recorded in these two months.'),
          )
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  for (final x in s.categories)
                    _CategoryRow(
                      item: x,
                      max: maxCategory,
                      currency: c,
                      previousLabel: prevLabel,
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _CompareTile extends StatelessWidget {
  const _CompareTile({
    required this.label,
    required this.value,
    required this.previous,
    required this.previousLabel,
    required this.currency,
    required this.higherIsGood,
  });

  final String label;
  final int value;
  final int previous;
  final String previousLabel;
  final String currency;
  final bool higherIsGood;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final diff = value - previous;
    final good = diff == 0 || (diff > 0) == higherIsGood;
    final color = good ? theme.colorScheme.income : theme.colorScheme.error;
    return PaddedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              Money.format(value, currency),
              style: theme.textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                diff >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
                size: 16,
                color: color,
              ),
              const SizedBox(width: 2),
              Flexible(
                child: Text(
                  '${Money.format(diff.abs(), currency)} vs $previousLabel',
                  style: theme.textTheme.bodySmall?.copyWith(color: color),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({
    required this.item,
    required this.max,
    required this.currency,
    required this.previousLabel,
  });

  final CategoryComparison item;
  final int max;
  final String currency;
  final String previousLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name = item.category?.name ?? 'Uncategorised';
    final color = item.category == null
        ? theme.colorScheme.outline
        : Color(item.category!.colorValue);
    final change = item.changeMinor;
    return Semantics(
      label:
          '$name: ${Money.format(item.thisMonthMinor, currency)}, '
          '$previousLabel ${Money.format(item.lastMonthMinor, currency)}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            CategoryAvatar(category: item.category),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(name, style: theme.textTheme.titleSmall),
                      ),
                      Text(
                        Money.format(item.thisMonthMinor, currency),
                        style: theme.textTheme.titleSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: max == 0 ? 0 : item.thisMonthMinor / max,
                      minHeight: 8,
                      color: color,
                      backgroundColor:
                          theme.colorScheme.surfaceContainerHighest,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    change == 0
                        ? 'Same as $previousLabel'
                        : '${change > 0 ? 'Up' : 'Down'} '
                              '${Money.format(change.abs(), currency)} from $previousLabel',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
