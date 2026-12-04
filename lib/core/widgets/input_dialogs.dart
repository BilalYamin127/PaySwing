import 'package:material_ui/material_ui.dart';

import '../utils/money.dart';
import 'amount_field.dart';

/// Asks for an amount. Returns minor units, or null if cancelled.
/// The dialog owns its controller so it is disposed only after the close
/// animation has finished.
Future<int?> showAmountDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String currencyCode,
  required String confirmLabel,
  int? initialMinor,
  bool allowZero = false,
}) => showDialog<int>(
  context: context,
  builder: (_) => _AmountDialog(
    title: title,
    message: message,
    currencyCode: currencyCode,
    confirmLabel: confirmLabel,
    initialMinor: initialMinor,
    allowZero: allowZero,
  ),
);

class _AmountDialog extends StatefulWidget {
  const _AmountDialog({
    required this.title,
    required this.message,
    required this.currencyCode,
    required this.confirmLabel,
    required this.initialMinor,
    required this.allowZero,
  });

  final String title;
  final String message;
  final String currencyCode;
  final String confirmLabel;
  final int? initialMinor;
  final bool allowZero;

  @override
  State<_AmountDialog> createState() => _AmountDialogState();
}

class _AmountDialogState extends State<_AmountDialog> {
  late final _controller = TextEditingController(
    text: widget.initialMinor == null || widget.initialMinor == 0
        ? ''
        : Money.toInputText(widget.initialMinor!, widget.currencyCode),
  );
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    final value = text.isEmpty && widget.allowZero
        ? 0
        : Money.parse(text, widget.currencyCode);
    if (value == null || (value == 0 && !widget.allowZero)) {
      setState(() => _error = 'Enter a valid amount');
      return;
    }
    Navigator.pop(context, value);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    scrollable: true,
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.message),
        const SizedBox(height: 16),
        AmountField(
          controller: _controller,
          currencyCode: widget.currencyCode,
          autofocus: true,
          errorText: _error,
          onSubmitted: (_) => _submit(),
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _submit, child: Text(widget.confirmLabel)),
    ],
  );
}

/// Asks for a short piece of text, such as a name.
Future<String?> showTextDialog(
  BuildContext context, {
  required String title,
  required String label,
  String? initial,
}) => showDialog<String>(
  context: context,
  builder: (_) => _TextDialog(title: title, label: label, initial: initial),
);

class _TextDialog extends StatefulWidget {
  const _TextDialog({required this.title, required this.label, this.initial});

  final String title;
  final String label;
  final String? initial;

  @override
  State<_TextDialog> createState() => _TextDialogState();
}

class _TextDialogState extends State<_TextDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: TextField(
      controller: _controller,
      autofocus: true,
      textCapitalization: TextCapitalization.sentences,
      decoration: InputDecoration(labelText: widget.label),
      onSubmitted: (v) => Navigator.pop(context, v),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () => Navigator.pop(context, _controller.text),
        child: const Text('Save'),
      ),
    ],
  );
}
