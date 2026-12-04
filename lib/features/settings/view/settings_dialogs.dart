import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/feedback.dart';
import '../../../core/widgets/input_dialogs.dart';
import '../../../domain/entities/app_settings.dart';
import '../viewmodel/data_management_view_model.dart';

Future<String?> pickCurrency(BuildContext context, String current) =>
    showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Currency'),
        children: [
          SizedBox(
            height: 400,
            width: 280,
            child: ListView(
              children: [
                for (final c in supportedCurrencies)
                  ListTile(
                    title: Text(c),
                    trailing: c == current ? const Icon(Icons.check) : null,
                    onTap: () => Navigator.pop(context, c),
                  ),
              ],
            ),
          ),
        ],
      ),
    );

/// Returns the new starting balance in minor units, or null if cancelled.
Future<int?> editStartingBalance(BuildContext context, AppSettings s) =>
    showAmountDialog(
      context,
      title: 'Starting balance',
      message:
          'Cash plus account money you had before recording in PaySwing. '
          'Change it to correct your balance.',
      currencyCode: s.currencyCode,
      confirmLabel: 'Save',
      initialMinor: s.startingBalanceMinor,
      allowZero: true,
    );

Future<int?> pickBufferPercent(BuildContext context, int current) =>
    showDialog<int>(
      context: context,
      builder: (context) => _BufferDialog(initial: current),
    );

class _BufferDialog extends StatefulWidget {
  const _BufferDialog({required this.initial});

  final int initial;

  @override
  State<_BufferDialog> createState() => _BufferDialogState();
}

class _BufferDialogState extends State<_BufferDialog> {
  late double _value = widget.initial.toDouble();

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Buffer size'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'PaySwing keeps this share of your lowest recent month aside and '
          'never counts it as spendable.',
        ),
        const SizedBox(height: 16),
        Text(
          '${_value.round()}%',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Slider(
          value: _value,
          max: 50,
          divisions: 10,
          label: '${_value.round()}%',
          onChanged: (v) => setState(() => _value = v),
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () => Navigator.pop(context, _value.round()),
        child: const Text('Save'),
      ),
    ],
  );
}

/// Pick a backup, show what is in it, and replace data after confirmation.
Future<void> importBackup(BuildContext context, WidgetRef ref) async {
  final data = ref.read(dataManagementViewModelProvider.notifier);
  final picked = await data.pickBackup();
  if (!context.mounted) return;
  final snapshot = picked.snapshot;
  if (snapshot == null) {
    if (picked.error != null) showMessage(context, picked.error!);
    return;
  }
  final ok = await confirm(
    context,
    title: 'Replace all data?',
    message:
        '${describeBackup(snapshot)}\n\nEverything currently in PaySwing will '
        'be replaced. This cannot be undone.',
    confirmLabel: 'Replace',
    destructive: true,
  );
  if (!ok) return;
  final error = await data.confirmImport(snapshot);
  if (context.mounted) {
    reportResult(context, error, success: 'Backup restored');
  }
}

Future<void> deleteAllData(BuildContext context, WidgetRef ref) async {
  final ok = await confirm(
    context,
    title: 'Delete all data?',
    message:
        'All income, spending, bills and settings are removed from this '
        'phone. Export a backup first if you might need it. This cannot be undone.',
    confirmLabel: 'Delete everything',
    destructive: true,
  );
  if (!ok || !context.mounted) return;
  final error = await ref
      .read(dataManagementViewModelProvider.notifier)
      .deleteAllData();
  if (context.mounted) {
    reportResult(context, error, success: 'All data deleted');
  }
}
