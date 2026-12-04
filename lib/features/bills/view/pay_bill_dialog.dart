import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/widgets/feedback.dart';
import '../../../core/widgets/input_dialogs.dart';
import '../model/bill_view.dart';
import '../viewmodel/bills_view_model.dart';

/// Confirms a bill payment; the amount can differ from the usual one.
Future<void> showPayBillDialog(
  BuildContext context,
  WidgetRef ref,
  BillView bill,
  String currencyCode,
) async {
  final amount = await showAmountDialog(
    context,
    title: 'Pay ${bill.item.name}',
    message:
        'Due ${Fmt.day(bill.next.dueDate)}. Change the amount if it was different.',
    currencyCode: currencyCode,
    confirmLabel: 'Mark paid',
    initialMinor: bill.item.amountMinor,
  );
  if (amount == null || !context.mounted) return;
  final error = await ref
      .read(billsViewModelProvider.notifier)
      .markPaid(bill, amountMinor: amount);
  if (context.mounted) {
    reportResult(context, error, success: '${bill.item.name} marked paid');
  }
}
