import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/routes.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/feedback.dart';
import '../viewmodel/home_view_model.dart';

class UpcomingBillsCard extends ConsumerWidget {
  const UpcomingBillsCard({super.key, required this.state});

  final HomeState state;
  static const maxShown = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bills = state.summary.billsDue;
    final theme = Theme.of(context);
    final c = state.settings.currencyCode;
    final now = state.now;

    if (bills.isEmpty) {
      return PaddedCard(
        onTap: () => context.go(AppRoutes.bills),
        child: Row(
          children: [
            Icon(Icons.check_circle_outline, color: theme.colorScheme.primary),
            const SizedBox(width: 12),
            const Expanded(
              child: Text('No bills due before your next income.'),
            ),
          ],
        ),
      );
    }

    return Card(
      child: Column(
        children: [
          for (final bill in bills.take(maxShown))
            ListTile(
              leading: CategoryAvatar(
                category: state.categories[bill.item.categoryId],
              ),
              title: Text(bill.item.name),
              subtitle: Text(
                bill.isOverdue(now)
                    ? 'Overdue since ${Fmt.shortDay(bill.dueDate)}'
                    : '${Fmt.day(bill.dueDate)} · ${Fmt.relativeTo(bill.dueDate, now)}',
                style: bill.isOverdue(now)
                    ? TextStyle(color: theme.colorScheme.error)
                    : null,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    Money.format(bill.item.amountMinor, c),
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    tooltip: 'Mark ${bill.item.name} paid',
                    icon: const Icon(Icons.check_circle_outline),
                    onPressed: () async {
                      final error = await ref
                          .read(homeViewModelProvider.notifier)
                          .markBillPaid(bill);
                      if (context.mounted) {
                        reportResult(
                          context,
                          error,
                          success: '${bill.item.name} marked paid',
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          if (bills.length > maxShown)
            TextButton(
              onPressed: () => context.go(AppRoutes.bills),
              child: Text('See all ${bills.length} bills'),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Row(
              children: [
                Text('Total', style: theme.textTheme.titleSmall),
                const Spacer(),
                Text(
                  Money.format(state.summary.billsDueMinor, c),
                  style: theme.textTheme.titleSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
