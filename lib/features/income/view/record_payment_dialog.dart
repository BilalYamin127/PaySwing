import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/feedback.dart';
import '../../../core/widgets/input_dialogs.dart';
import '../../../domain/entities/income_source.dart';
import '../viewmodel/income_view_model.dart';

/// Records money received from [source] today.
Future<void> showRecordPaymentDialog(
  BuildContext context,
  WidgetRef ref,
  IncomeSource source,
  String currencyCode,
) async {
  final amount = await showAmountDialog(
    context,
    title: 'Paid by ${source.name}',
    message: 'How much arrived today?',
    currencyCode: currencyCode,
    confirmLabel: 'Save',
    initialMinor: source.expectedAmountMinor,
  );
  if (amount == null || !context.mounted) return;
  final error = await ref
      .read(incomeViewModelProvider.notifier)
      .recordPayment(source, amountMinor: amount);
  if (context.mounted) reportResult(context, error, success: 'Income added');
}
