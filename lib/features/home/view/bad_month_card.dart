import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/feedback.dart';
import '../viewmodel/home_view_model.dart';

class BadMonthCard extends ConsumerWidget {
  const BadMonthCard({super.key, required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final on = state.settings.badMonthMode;
    final scheme = Theme.of(context).colorScheme;
    final trimmed = state.summary.trimmedBills;
    final subtitle = on
        ? trimmed.isEmpty
              ? 'On. Non-essential bills are left out and their reminders muted.'
              : 'On. Skipping ${trimmed.length} non-essential '
                    '${trimmed.length == 1 ? 'bill' : 'bills'} '
                    '(${Money.format(state.summary.trimmedMinor, state.settings.currencyCode)}).'
        : 'Tight month? Trim non-essential bills from your plan.';
    return Card(
      color: on ? scheme.warning.withValues(alpha: 0.16) : null,
      child: SwitchListTile(
        secondary: Icon(
          Icons.shield_outlined,
          color: on ? scheme.warning : scheme.primary,
        ),
        title: const Text('Bad month mode'),
        subtitle: Text(subtitle),
        value: on,
        onChanged: (v) async {
          final error = await ref
              .read(homeViewModelProvider.notifier)
              .setBadMonthMode(v);
          if (context.mounted) reportResult(context, error);
        },
      ),
    );
  }
}
