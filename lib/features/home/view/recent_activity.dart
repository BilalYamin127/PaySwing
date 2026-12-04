import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/feedback.dart';
import '../../../domain/entities/transaction_entry.dart';
import '../viewmodel/home_view_model.dart';

class RecentActivity extends ConsumerWidget {
  const RecentActivity({super.key, required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (state.recent.isEmpty) {
      return PaddedCard(
        onTap: () => context.push(AppRoutes.add),
        child: const Row(
          children: [
            Icon(Icons.add_circle_outline),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Nothing recorded yet. Tap + to add spending or income.',
              ),
            ),
          ],
        ),
      );
    }
    return Card(
      child: Column(
        children: [
          for (final t in state.recent)
            Dismissible(
              key: ValueKey(t.id),
              direction: DismissDirection.endToStart,
              background: Container(
                color: Theme.of(context).colorScheme.errorContainer,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 24),
                child: Icon(
                  Icons.delete_outline,
                  color: Theme.of(context).colorScheme.onErrorContainer,
                ),
              ),
              onDismissed: (_) => _delete(context, ref, t),
              child: TransactionTile(entry: t, state: state),
            ),
        ],
      ),
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    TransactionEntry t,
  ) async {
    final vm = ref.read(homeViewModelProvider.notifier);
    final error = await vm.deleteTransaction(t);
    if (!context.mounted) return;
    if (error != null) {
      showMessage(context, error);
      return;
    }
    showMessage(
      context,
      'Deleted',
      actionLabel: 'Undo',
      onAction: () => vm.restoreTransaction(t),
    );
  }
}

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.entry, required this.state});

  final TransactionEntry entry;
  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final category = state.categories[entry.categoryId];
    final source = state.sources[entry.sourceId];
    final label = entry.isIncome
        ? (source?.name ?? 'Income')
        : (category?.name ?? 'Spending');
    final note = entry.note;
    final title = note != null && note.isNotEmpty ? note : label;
    final amount = Money.format(
      entry.signedAmountMinor,
      state.settings.currencyCode,
      showSign: true,
    );
    return ListTile(
      leading: entry.isIncome
          ? CategoryAvatar(
              icon: Icons.south_west,
              color: theme.colorScheme.income,
            )
          : CategoryAvatar(category: category),
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text('${Fmt.listDay(entry.date, state.now)} · $label'),
      trailing: Text(
        amount,
        style: theme.textTheme.titleSmall?.copyWith(
          color: entry.isIncome ? theme.colorScheme.income : null,
        ),
      ),
      onTap: () => context.push(AppRoutes.edit(entry.id!)),
    );
  }
}
