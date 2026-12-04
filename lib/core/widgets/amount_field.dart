import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Number entry for money with the currency symbol in front.
class AmountField extends StatelessWidget {
  const AmountField({
    super.key,
    required this.controller,
    required this.currencyCode,
    this.label = 'Amount',
    this.autofocus = false,
    this.large = false,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.textInputAction,
  });

  final TextEditingController controller;
  final String currencyCode;
  final String label;
  final bool autofocus;

  /// Big style used on quick add.
  final bool large;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? errorText;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    final symbol = NumberFormat.simpleCurrency(name: currencyCode)
        .currencySymbol;
    final theme = Theme.of(context);
    final style = large
        ? theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w600)
        : null;
    return TextField(
      controller: controller,
      autofocus: autofocus,
      style: style,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: textInputAction,
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        labelText: large ? null : label,
        hintText: large ? '0' : null,
        prefixText: '$symbol ',
        prefixStyle: style,
        errorText: errorText,
      ),
    );
  }
}
