import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/app_shell.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/feedback.dart';
import '../../../core/widgets/state_views.dart';
import '../model/bill_view.dart';
import '../viewmodel/bills_view_model.dart';
import 'bill_editor_sheet.dart';
import 'bill_labels.dart';
import 'pay_bill_dialog.dart';

class BillsScreen extends ConsumerWidget {
  const BillsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bills = ref.watch(billsViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bills & recurring'),
        actions: [
          IconButton(
            tooltip: 'Add bill',
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => showBillEditor(context),
          ),
          const SettingsAction(),
        ],
      ),
      body: AsyncValueView(
        value: bills,
        onRetry: () => ref.invalidate(billsViewModelProvider),
        isEmpty: (s) => s.bills.isEmpty,
        empty: EmptyView(
          icon: Icons.receipt_long_outlined,
          title: 'No bills yet',
          message:
              'Add rent, phone, subscriptions and anything else that repeats. '
              'PaySwing sets money aside for them before payday and reminds you.',
          actionLabel: 'Add a bill',
          onAction: () => showBillEditor(context),
        ),
        data: (s) => _BillsList(state: s),
      ),
    );
  }
}

class _BillsList extends StatelessWidget {
  const _BillsList({required this.state});

  final BillsState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groups = <BillStatus, List<BillView>>{};
    for (final b in state.bills) {
      (groups[b.status] ??= []).add(b);
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        PaddedCard(
          color: theme.colorScheme.secondaryContainer,
          child: Row(
            children: [
              Icon(
                Icons.calendar_month_outlined,
                color: theme.colorScheme.onSecondaryContainer,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'About ${Money.format(state.monthlyTotalMinor, state.currencyCode)} '
                  'a month in bills',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (!state.remindersEnabled)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Reminders are off. Turn them on in Settings.',
              style: theme.textTheme.bodySmall,
            ),
          ),
        for (final entry in groups.entries) ...[
          SectionHeader(billStatusLabel(entry.key)),
          Card(
            child: Column(
              children: [
                for (final b in entry.value) _BillTile(bill: b, state: state),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _BillTile extends ConsumerWidget {
  const _BillTile({required this.bill, required this.state});

  final BillView bill;
  final BillsState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final item = bill.item;
    final payable = bill.status != BillStatus.paused;
    final due = switch (bill.status) {
      BillStatus.paused => billScheduleLabel(item),
      BillStatus.overdue =>
        'Was due ${Fmt.shortDay(bill.next.dueDate)} · ${Fmt.relativeDays(bill.daysUntilDue)}',
      _ =>
        '${Fmt.day(bill.next.dueDate)} · ${Fmt.relativeDays(bill.daysUntilDue)}',
    };
    final dueColor = switch (bill.status) {
      BillStatus.overdue => theme.colorScheme.error,
      BillStatus.dueSoon => theme.colorScheme.warning,
      _ => null,
    };
    return ListTile(
      leading: CategoryAvatar(category: state.categories[item.categoryId]),
      title: Text(item.name),
      subtitle: Text(
        [due, if (!item.isEssential) 'Non-essential'].join('\n'),
        style: TextStyle(color: dueColor),
      ),
      isThreeLine: !item.isEssential,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            Money.format(item.amountMinor, state.currencyCode),
            style: theme.textTheme.titleSmall,
          ),
          if (payable)
            IconButton(
              tooltip: 'Mark ${item.name} paid',
              icon: const Icon(Icons.check_circle_outline),
              onPressed: () =>
                  showPayBillDialog(context, ref, bill, state.currencyCode),
            ),
        ],
      ),
      onTap: () => showBillEditor(context, bill: item),
      onLongPress: () => _menu(context, ref),
    );
  }

  Future<void> _menu(BuildContext context, WidgetRef ref) async {
    final vm = ref.read(billsViewModelProvider.notifier);
    final item = bill.item;
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                item.isActive
                    ? Icons.pause_circle_outline
                    : Icons.play_circle_outline,
              ),
              title: Text(
                item.isActive ? 'Pause this bill' : 'Resume this bill',
              ),
              onTap: () => Navigator.pop(context, 'toggle'),
            ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Edit'),
              onTap: () => Navigator.pop(context, 'edit'),
            ),
          ],
        ),
      ),
    );
    if (!context.mounted) return;
    switch (action) {
      case 'toggle':
        final error = await vm.setActive(item, !item.isActive);
        if (context.mounted) reportResult(context, error);
      case 'edit':
        await showBillEditor(context, bill: item);
    }
  }
}
