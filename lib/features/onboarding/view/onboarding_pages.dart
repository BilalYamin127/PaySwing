import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/amount_field.dart';
import '../../../domain/entities/enums.dart';
import '../viewmodel/onboarding_view_model.dart';
import '../../income/view/income_labels.dart';

class _PageBody extends StatelessWidget {
  const _PageBody({
    required this.icon,
    required this.title,
    required this.text,
    this.children = const [],
  });

  final IconData icon;
  final String title;
  final String text;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: CircleAvatar(
            radius: 36,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Icon(icon, size: 36, color: theme.colorScheme.primary),
          ),
        ),
        const SizedBox(height: 24),
        Semantics(
          header: true,
          child: Text(title, style: theme.textTheme.headlineMedium),
        ),
        const SizedBox(height: 12),
        Text(
          text,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        ...children,
      ],
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) => const _PageBody(
    icon: Icons.waves,
    title: 'Know what is safe to spend today',
    text:
        'Your income changes. PaySwing plans around your bills and a safety '
        'buffer, then tells you one number: what you can spend today until '
        'money comes in again.',
    children: [
      _Point(
        Icons.event_available_outlined,
        'Bills due before payday are set aside first',
      ),
      _Point(
        Icons.savings_outlined,
        'A buffer based on your lowest recent month',
      ),
      _Point(Icons.shield_outlined, 'Bad month mode trims the non-essentials'),
      _Point(
        Icons.lock_outline,
        'Works offline. Your data stays on this phone',
      ),
    ],
  );
}

class _Point extends StatelessWidget {
  const _Point(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
    title: Text(text),
  );
}

class MoneyNowPage extends ConsumerStatefulWidget {
  const MoneyNowPage({super.key});

  @override
  ConsumerState<MoneyNowPage> createState() => _MoneyNowPageState();
}

class _MoneyNowPageState extends ConsumerState<MoneyNowPage> {
  late final _balance = TextEditingController(
    text: ref.read(onboardingViewModelProvider).balanceText,
  );

  @override
  void dispose() {
    _balance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingViewModelProvider);
    final vm = ref.read(onboardingViewModelProvider.notifier);
    return _PageBody(
      icon: Icons.account_balance_wallet_outlined,
      title: 'Where are you today?',
      text:
          'Add up the cash and money in your accounts you can spend from. '
          'A rough number is fine; you can change it later.',
      children: [
        DropdownMenu<String>(
          initialSelection: state.currencyCode,
          label: const Text('Currency'),
          expandedInsets: EdgeInsets.zero,
          enableFilter: true,
          requestFocusOnTap: true,
          menuHeight: 320,
          onSelected: (c) => c == null ? null : vm.setCurrency(c),
          dropdownMenuEntries: [
            for (final c in supportedCurrencies)
              DropdownMenuEntry(value: c, label: c),
          ],
        ),
        const SizedBox(height: 16),
        AmountField(
          controller: _balance,
          currencyCode: state.currencyCode,
          label: 'Money you have now',
          onChanged: vm.setBalanceText,
        ),
      ],
    );
  }
}

class NextIncomePage extends ConsumerStatefulWidget {
  const NextIncomePage({super.key});

  @override
  ConsumerState<NextIncomePage> createState() => _NextIncomePageState();
}

class _NextIncomePageState extends ConsumerState<NextIncomePage> {
  late final _name = TextEditingController(
    text: ref.read(onboardingViewModelProvider).incomeName,
  );
  late final _amount = TextEditingController(
    text: ref.read(onboardingViewModelProvider).incomeAmountText,
  );

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _pickDate(DateTime? current) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? now,
      firstDate: now.subtract(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 366)),
      helpText: 'Next expected income',
    );
    if (picked != null) {
      ref.read(onboardingViewModelProvider.notifier).setNextIncomeDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingViewModelProvider);
    final vm = ref.read(onboardingViewModelProvider.notifier);
    return _PageBody(
      icon: Icons.payments_outlined,
      title: 'When do you next get paid?',
      text:
          'Add your main income so PaySwing knows how many days your money '
          'must last. Optional: you can add more sources later.',
      children: [
        TextField(
          controller: _name,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            labelText: 'Income name',
            hintText: 'For example: Clients, Shop sales, Deliveries',
          ),
          onChanged: vm.setIncomeName,
        ),
        const SizedBox(height: 16),
        AmountField(
          controller: _amount,
          currencyCode: state.currencyCode,
          label: 'Usual amount',
          onChanged: vm.setIncomeAmountText,
        ),
        const SizedBox(height: 16),
        Text('How often', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final f in IncomeFrequency.values)
              ChoiceChip(
                label: Text(incomeFrequencyLabel(f)),
                selected: state.frequency == f,
                onSelected: (_) => vm.setFrequency(f),
              ),
          ],
        ),
        const SizedBox(height: 16),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event_outlined),
          title: const Text('Next expected'),
          subtitle: Text(
            state.nextIncomeDate == null
                ? 'Not set'
                : Fmt.day(state.nextIncomeDate!),
          ),
          trailing: const Icon(Icons.edit_calendar_outlined),
          onTap: () => _pickDate(state.nextIncomeDate),
        ),
      ],
    );
  }
}
