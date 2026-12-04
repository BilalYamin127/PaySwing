import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/money.dart';
import '../../../core/widgets/amount_field.dart';
import '../../../core/widgets/feedback.dart';
import '../../../domain/entities/enums.dart';
import '../../../domain/entities/recurring_item.dart';
import '../viewmodel/bills_view_model.dart';
import 'bill_labels.dart';

/// Add a bill, or edit [bill] when given.
Future<void> showBillEditor(BuildContext context, {RecurringItem? bill}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => BillEditorSheet(bill: bill),
    );

class BillEditorSheet extends ConsumerStatefulWidget {
  const BillEditorSheet({super.key, this.bill});

  final RecurringItem? bill;

  @override
  ConsumerState<BillEditorSheet> createState() => _BillEditorSheetState();
}

class _BillEditorSheetState extends ConsumerState<BillEditorSheet> {
  // Form fields are UI state; validation and saving happen in the ViewModel
  // and repository.
  late final _name = TextEditingController(text: widget.bill?.name);
  late final _amount = TextEditingController();
  late var _frequency = widget.bill?.frequency ?? BillFrequency.monthly;
  late var _dueDay = widget.bill?.dueDay ?? DateTime.now().day;
  late var _dueMonth = widget.bill?.dueMonth ?? DateTime.now().month;
  late int? _categoryId = widget.bill?.categoryId;
  late var _essential = widget.bill?.isEssential ?? true;
  late var _reminder = widget.bill?.reminderEnabled ?? true;
  var _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  void _setFrequency(BillFrequency f) => setState(() {
    _frequency = f;
    _dueDay = f == BillFrequency.weekly
        ? DateTime.now().weekday
        : _dueDay.clamp(1, 31);
    if (f != BillFrequency.weekly && _dueDay > 31) _dueDay = 1;
  });

  Future<void> _save(String currency) async {
    final amount = Money.parse(_amount.text, currency);
    if (amount == null) {
      showMessage(context, 'Enter the bill amount.');
      return;
    }
    setState(() => _saving = true);
    final base = widget.bill;
    final item = RecurringItem(
      id: base?.id,
      name: _name.text,
      amountMinor: amount,
      frequency: _frequency,
      dueDay: _dueDay,
      dueMonth: _frequency == BillFrequency.yearly ? _dueMonth : null,
      categoryId: _categoryId,
      isEssential: _essential,
      reminderEnabled: _reminder,
      lastPaidDueDate: base?.lastPaidDueDate,
      isActive: base?.isActive ?? true,
    );
    final error = await ref.read(billsViewModelProvider.notifier).save(item);
    if (!mounted) return;
    setState(() => _saving = false);
    if (reportResult(context, error)) Navigator.pop(context);
  }

  Future<void> _delete() async {
    final bill = widget.bill!;
    final ok = await confirm(
      context,
      title: 'Delete ${bill.name}?',
      message: 'Past payments stay in your history.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    final error = await ref
        .read(billsViewModelProvider.notifier)
        .delete(bill.id!);
    if (mounted && reportResult(context, error)) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(billsViewModelProvider).value;
    if (state == null) return const SizedBox(height: 200);
    final currency = state.currencyCode;
    if (_amount.text.isEmpty && widget.bill != null) {
      _amount.text = Money.toInputText(widget.bill!.amountMinor, currency);
    }
    final categories = state.categories.values.where(
      (c) => !c.isArchived || c.id == _categoryId,
    );
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        children: [
          Text(
            widget.bill == null ? 'New bill' : 'Edit bill',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Name',
              hintText: 'Rent, phone, gym…',
            ),
          ),
          const SizedBox(height: 12),
          AmountField(controller: _amount, currencyCode: currency),
          const SizedBox(height: 16),
          SegmentedButton<BillFrequency>(
            segments: [
              for (final f in BillFrequency.values)
                ButtonSegment(value: f, label: Text(billFrequencyLabel(f))),
            ],
            selected: {_frequency},
            onSelectionChanged: (v) => _setFrequency(v.first),
          ),
          const SizedBox(height: 16),
          _dueDatePicker(),
          const SizedBox(height: 16),
          DropdownMenu<int?>(
            initialSelection: _categoryId,
            label: const Text('Category'),
            expandedInsets: EdgeInsets.zero,
            onSelected: (v) => setState(() => _categoryId = v),
            dropdownMenuEntries: [
              const DropdownMenuEntry(value: null, label: 'None'),
              for (final c in categories)
                DropdownMenuEntry(value: c.id, label: c.name),
            ],
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Essential'),
            subtitle: const Text(
              'Bad month mode keeps essential bills and trims the rest',
            ),
            value: _essential,
            onChanged: (v) => setState(() => _essential = v),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Remind me'),
            subtitle: const Text('A notification before it is due'),
            value: _reminder,
            onChanged: (v) => setState(() => _reminder = v),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _saving ? null : () => _save(currency),
            child: Text(widget.bill == null ? 'Add bill' : 'Save'),
          ),
          if (widget.bill != null) ...[
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: _saving ? null : _delete,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete bill'),
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _dueDatePicker() {
    switch (_frequency) {
      case BillFrequency.weekly:
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var d = 1; d <= 7; d++)
              ChoiceChip(
                label: Text(DateFormat.E().format(DateTime(2024, 1, d))),
                tooltip: DateFormat.EEEE().format(DateTime(2024, 1, d)),
                selected: _dueDay == d,
                onSelected: (_) => setState(() => _dueDay = d),
              ),
          ],
        );
      case BillFrequency.monthly:
        return _dayMenu('Due on day');
      case BillFrequency.yearly:
        return Row(
          children: [
            Expanded(
              child: DropdownMenu<int>(
                initialSelection: _dueMonth,
                label: const Text('Month'),
                expandedInsets: EdgeInsets.zero,
                onSelected: (v) => setState(() => _dueMonth = v ?? _dueMonth),
                dropdownMenuEntries: [
                  for (var m = 1; m <= 12; m++)
                    DropdownMenuEntry(
                      value: m,
                      label: DateFormat.MMMM().format(DateTime(2024, m)),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: _dayMenu('Day')),
          ],
        );
    }
  }

  Widget _dayMenu(String label) => DropdownMenu<int>(
    initialSelection: _dueDay.clamp(1, 31),
    label: Text(label),
    expandedInsets: EdgeInsets.zero,
    menuHeight: 300,
    onSelected: (v) => setState(() => _dueDay = v ?? _dueDay),
    dropdownMenuEntries: [
      for (var d = 1; d <= 31; d++)
        DropdownMenuEntry(value: d, label: ordinal(d)),
    ],
  );
}
