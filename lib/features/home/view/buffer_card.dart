import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/common.dart';
import '../viewmodel/home_view_model.dart';

/// How much of the safety buffer is covered after bills.
class BufferCard extends StatelessWidget {
  const BufferCard({super.key, required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = state.summary;
    final c = state.settings.currencyCode;
    final ratio = s.bufferFilledRatio.clamp(0.0, 1.0);
    final full = ratio >= 1;
    final color = full
        ? theme.colorScheme.primary
        : ratio >= 0.5
        ? theme.colorScheme.warning
        : theme.colorScheme.error;
    final percent = (ratio * 100).round();

    return PaddedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.savings_outlined, color: color),
              const SizedBox(width: 8),
              Expanded(
                child: Text('Buffer', style: theme.textTheme.titleMedium),
              ),
              Text(
                s.bufferTargetMinor == 0 ? 'No target yet' : '$percent%',
                style: theme.textTheme.titleMedium?.copyWith(color: color),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Semantics(
            label: 'Buffer $percent percent covered',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 12,
                color: color,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            s.bufferTargetMinor == 0
                ? 'Record some income and PaySwing will set a buffer from your lowest month.'
                : '${Money.format(s.bufferFilledMinor, c)} of '
                      '${Money.format(s.bufferTargetMinor, c)} kept aside '
                      '(${state.settings.bufferPercent}% of your lowest recent month).',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
