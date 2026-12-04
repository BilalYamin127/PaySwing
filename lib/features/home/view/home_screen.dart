import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/routes.dart';
import '../../../core/utils/clock.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_shell.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/state_views.dart';
import '../viewmodel/home_view_model.dart';
import 'bad_month_card.dart';
import 'buffer_card.dart';
import 'recent_activity.dart';
import 'safe_to_spend_card.dart';
import 'upcoming_bills_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final home = ref.watch(homeViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Today, ${Fmt.shortDay(ref.watch(clockProvider)())}'),
        actions: const [SettingsAction()],
      ),
      body: AsyncValueView(
        value: home,
        onRetry: () => ref.invalidate(homeViewModelProvider),
        isEmpty: (s) => s.isNewUser,
        empty: const _GetStarted(),
        data: (s) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
          children: [
            SafeToSpendCard(state: s),
            if (!s.summary.nextIncomeKnown) ...[
              const SizedBox(height: 12),
              const _AddIncomeBanner(),
            ],
            const SizedBox(height: 12),
            BadMonthCard(state: s),
            const SizedBox(height: 12),
            BufferCard(state: s),
            const SectionHeader('Bills before payday'),
            UpcomingBillsCard(state: s),
            SectionHeader(
              'Recent activity',
              trailing: s.recent.isEmpty
                  ? null
                  : Text(
                      'Tap to edit, swipe to delete',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
            ),
            RecentActivity(state: s),
          ],
        ),
      ),
    );
  }
}

class _AddIncomeBanner extends StatelessWidget {
  const _AddIncomeBanner();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return PaddedCard(
      color: scheme.tertiaryContainer,
      onTap: () => context.go(AppRoutes.income),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: scheme.onTertiaryContainer),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'No payday set, so this assumes your money must last 30 days. '
              'Add when you next expect income.',
              style: TextStyle(color: scheme.onTertiaryContainer),
            ),
          ),
          Icon(Icons.chevron_right, color: scheme.onTertiaryContainer),
        ],
      ),
    );
  }
}

class _GetStarted extends StatelessWidget {
  const _GetStarted();

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const EmptyView(
        icon: Icons.waves,
        title: 'Let us find your daily number',
        message:
            'Add when you expect money, your regular bills, or your current '
            'balance in Settings. PaySwing does the rest.',
      ),
      _StartTile(
        icon: Icons.payments_outlined,
        title: 'Add an income source',
        onTap: () => context.go(AppRoutes.income),
      ),
      _StartTile(
        icon: Icons.receipt_long_outlined,
        title: 'Add a bill',
        onTap: () => context.go(AppRoutes.bills),
      ),
      _StartTile(
        icon: Icons.account_balance_wallet_outlined,
        title: 'Set the money you have now',
        onTap: () => context.push(AppRoutes.settings),
      ),
    ],
  );
}

class _StartTile extends StatelessWidget {
  const _StartTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Card(
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    ),
  );
}
