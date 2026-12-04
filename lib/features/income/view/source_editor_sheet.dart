import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/amount_field.dart';
import '../../../core/widgets/feedback.dart';
import '../../../domain/entities/enums.dart';
import '../../../domain/entities/income_source.dart';
import '../viewmodel/income_view_model.dart';
import 'income_labels.dart';

Future<void> showSourceEditor(BuildContext context, {IncomeSource? source}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => SourceEditorSheet(source: source),
    );

class SourceEditorSheet extends ConsumerStatefulWidget {
  const SourceEditorSheet({super.key, this.source});

  final IncomeSource? source;

  @override
  ConsumerState<SourceEditorSheet> createState() => _SourceEditorSheetState();
}

class _SourceEditorSheetState extends ConsumerState<SourceEditorSheet> {
  late final _name = TextEditingController(text: widget.source?.name);
  final _amount = TextEditingController();
  late var _frequency = widget.source?.frequency ?? IncomeFrequency.monthly;
  late DateTime? _next = widget.source?.nextExpectedDate;
  late var _active = widget.source?.isActive ?? true;
  var _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _next ?? now,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now.add(const Duration(days: 366)),
      helpText: 'Next expected payment',
    );
    if (picked != null) setState(() => _next = picked);
  }

  Future<void> _save(String currency) async {
    final amount = _amount.text.trim().isEmpty
        ? 0
        : Money.parse(_amount.text, currency);
    if (amount == null) {
      showMessage(context, 'Enter a valid amount.');
      return;
    }
    setState(() => _saving = true);
    final error = await ref
        .read(incomeViewModelProvider.notifier)
        .save(
          IncomeSource(
            id: widget.source?.id,
            name: _name.text,
            expectedAmountMinor: amount,
            frequency: _frequency,
            nextExpectedDate: _next,
            isActive: _active,
          ),
        );
    if (!mounted) return;
    setState(() => _saving = false);
    if (reportResult(context, error)) Navigator.pop(context);
  }

  Future<void> _delete() async {
    final s = widget.source!;
    final ok = await confirm(
      context,
      title: 'Delete ${s.name}?',
      message: 'Income already recorded stays in your history.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    final error = await ref
        .read(incomeViewModelProvider.notifier)
        .delete(s.id!);
    if (mounted && reportResult(context, error)) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(incomeViewModelProvider).value;
    if (state == null) return const SizedBox(height: 200);
    final currency = state.currencyCode;
    final source = widget.source;
    if (_amount.text.isEmpty &&
        source != null &&
        source.expectedAmountMinor > 0) {
      _amount.text = Money.toInputText(source.expectedAmountMinor, currency);
    }
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        children: [
          Text(
            source == null ? 'New income source' : 'Edit income source',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Name',
              hintText: 'Clients, deliveries, shop…',
            ),
          ),
          const SizedBox(height: 12),
          AmountField(
            controller: _amount,
            currencyCode: currency,
            label: 'Usual amount per payment',
          ),
          const SizedBox(height: 16),
          Text('How often', style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in IncomeFrequency.values)
                ChoiceChip(
                  label: Text(incomeFrequencyLabel(f)),
                  selected: _frequency == f,
                  onSelected: (_) => setState(() => _frequency = f),
                ),
            ],
          ),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event_outlined),
            title: const Text('Next expected'),
            subtitle: Text(_next == null ? 'Not set' : Fmt.day(_next!)),
            trailing: _next == null
                ? const Icon(Icons.edit_calendar_outlined)
                : IconButton(
                    tooltip: 'Clear date',
                    icon: const Icon(Icons.clear),
                    onPressed: () => setState(() => _next = null),
                  ),
            onTap: _pickDate,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Active'),
            subtitle: const Text('Paused sources are left out of forecasts'),
            value: _active,
            onChanged: (v) => setState(() => _active = v),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _saving ? null : () => _save(currency),
            child: Text(source == null ? 'Add source' : 'Save'),
          ),
          if (source != null) ...[
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: _saving ? null : _delete,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete source'),
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
