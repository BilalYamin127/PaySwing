import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/amount_field.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/feedback.dart';
import '../../../core/widgets/state_views.dart';
import '../../../domain/entities/enums.dart';
import '../model/quick_add_options.dart';
import '../viewmodel/quick_add_view_model.dart';

/// Add or edit income or spending. Fast path: type the amount, tap a
/// category (or income source) and it is saved.
class QuickAddScreen extends ConsumerWidget {
  const QuickAddScreen({
    super.key,
    this.editId,
    this.initialType = TransactionType.expense,
  });

  final int? editId;
  final TransactionType initialType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = quickAddViewModelProvider(
      editId: editId,
      initialType: initialType,
    );
    final form = ref.watch(provider);
    final options = ref.watch(quickAddOptionsProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Close',
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        title: Text(editId == null ? 'Add' : 'Edit'),
      ),
      body: switch ((form, options)) {
        (AsyncData(value: final s), AsyncData(value: final o)) => _QuickAddForm(
          provider: provider,
          state: s,
          options: o,
        ),
        (AsyncError(:final error), _) ||
        (_, AsyncError(:final error)) => ErrorView(
          error: error,
          onRetry: () {
            ref.invalidate(provider);
            ref.invalidate(quickAddOptionsProvider);
          },
        ),
        _ => const LoadingView(),
      },
    );
  }
}

class _QuickAddForm extends ConsumerStatefulWidget {
  const _QuickAddForm({
    required this.provider,
    required this.state,
    required this.options,
  });

  final QuickAddViewModelProvider provider;
  final QuickAddState state;
  final QuickAddOptions options;

  @override
  ConsumerState<_QuickAddForm> createState() => _QuickAddFormState();
}

class _QuickAddFormState extends ConsumerState<_QuickAddForm> {
  late final _amount = TextEditingController(text: widget.state.amountText);
  late final _note = TextEditingController(text: widget.state.note);

  QuickAddViewModel get _vm => ref.read(widget.provider.notifier);

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _done(Future<bool> saving) async {
    final ok = await saving;
    if (!ok || !mounted) return;
    final s = widget.state;
    showMessage(
      context,
      s.isEditing
          ? 'Changes saved'
          : (s.isIncome ? 'Income added' : 'Spending added'),
    );
    context.pop();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.state.date,
      firstDate: DateTime(2000),
      lastDate: DateUtilsX.addDays(DateTime.now(), 366),
    );
    if (picked == null) return;
    final old = widget.state.date;
    _vm.setDate(
      DateTime(picked.year, picked.month, picked.day, old.hour, old.minute),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final o = widget.options;
    final theme = Theme.of(context);
    final isToday = DateUtilsX.isSameDay(s.date, DateTime.now());

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          SegmentedButton<TransactionType>(
            segments: const [
              ButtonSegment(
                value: TransactionType.expense,
                label: Text('Spending'),
                icon: Icon(Icons.north_east),
              ),
              ButtonSegment(
                value: TransactionType.income,
                label: Text('Income'),
                icon: Icon(Icons.south_west),
              ),
            ],
            selected: {s.type},
            onSelectionChanged: (v) => _vm.setType(v.first),
          ),
          const SizedBox(height: 16),
          AmountField(
            controller: _amount,
            currencyCode: o.currencyCode,
            autofocus: !s.isEditing,
            large: true,
            onChanged: _vm.setAmountText,
            onSubmitted: (_) => _done(_vm.save()),
            errorText: s.error,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _note,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Note (optional)',
                    prefixIcon: Icon(Icons.notes),
                  ),
                  onChanged: _vm.setNote,
                ),
              ),
              const SizedBox(width: 8),
              ActionChip(
                avatar: const Icon(Icons.event_outlined, size: 18),
                label: Text(isToday ? 'Today' : Fmt.shortDay(s.date)),
                tooltip: 'Change date',
                onPressed: _pickDate,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            s.isEditing
                ? (s.isIncome ? 'Income source' : 'Category')
                : (s.isIncome
                      ? 'Tap where it came from to save'
                      : 'Tap a category to save'),
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          if (s.isIncome) _sourceChips(s, o) else _categoryChips(s, o),
          if (s.isEditing) ...[
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: s.isSaving ? null : () => _done(_vm.save()),
              icon: const Icon(Icons.check),
              label: const Text('Save changes'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _categoryChips(QuickAddState s, QuickAddOptions o) {
    final scheme = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final c in o.categories)
          ChoiceChip(
            avatar: CategoryAvatar(category: c),
            labelPadding: const EdgeInsets.symmetric(horizontal: 4),
            label: Text(
              o.badMonthMode && !c.isEssential
                  ? '${c.name} · non-essential'
                  : c.name,
            ),
            selected: s.categoryId == c.id,
            side: o.badMonthMode && !c.isEssential
                ? BorderSide(color: scheme.warning)
                : null,
            onSelected: s.isSaving
                ? null
                : (_) => s.isEditing
                      ? _vm.selectCategory(c.id)
                      : _done(_vm.saveWithCategory(c.id)),
          ),
      ],
    );
  }

  Widget _sourceChips(QuickAddState s, QuickAddOptions o) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final src in o.sources)
        ChoiceChip(
          avatar: const Icon(Icons.payments_outlined, size: 18),
          label: Text(src.name),
          selected: s.sourceId == src.id,
          onSelected: s.isSaving
              ? null
              : (_) => s.isEditing
                    ? _vm.selectSource(src.id)
                    : _done(_vm.saveWithSource(src.id)),
        ),
      ChoiceChip(
        avatar: const Icon(Icons.add_card_outlined, size: 18),
        label: const Text('Other income'),
        selected: s.isEditing && s.sourceId == null,
        onSelected: s.isSaving
            ? null
            : (_) => s.isEditing
                  ? _vm.selectSource(null)
                  : _done(_vm.saveWithSource(null)),
      ),
    ],
  );
}
