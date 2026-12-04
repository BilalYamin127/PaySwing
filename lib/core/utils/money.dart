import 'package:intl/intl.dart';

/// Money is always stored as integer minor units (cents, paisa, ...).
/// This class converts between minor units and user-facing text without
/// using floating point for the stored value.
abstract final class Money {
  static final Map<String, int> _digitsCache = {};

  /// Number of minor-unit digits for [currencyCode] (2 for USD, 0 for JPY).
  static int decimalDigits(String currencyCode) => _digitsCache.putIfAbsent(
    currencyCode,
    () => NumberFormat.currency(name: currencyCode).decimalDigits ?? 2,
  );

  static String format(
    int amountMinor,
    String currencyCode, {
    bool compact = false,
    bool showSign = false,
    String? locale,
  }) {
    final digits = decimalDigits(currencyCode);
    final NumberFormat formatter = compact
        ? NumberFormat.compactSimpleCurrency(
            name: currencyCode,
            locale: locale,
            decimalDigits: amountMinor.abs() < _pow10(digits) * 1000 ? 0 : 1,
          )
        : NumberFormat.simpleCurrency(
            name: currencyCode,
            locale: locale,
            decimalDigits: digits,
          );
    final major = amountMinor / _pow10(digits);
    final text = formatter.format(major);
    if (showSign && amountMinor > 0) return '+$text';
    return text;
  }

  /// Formats without a currency symbol, for editing fields ("12.50").
  static String toInputText(int amountMinor, String currencyCode) {
    final digits = decimalDigits(currencyCode);
    if (digits == 0) return amountMinor.toString();
    final factor = _pow10(digits);
    final whole = amountMinor ~/ factor;
    final frac = (amountMinor.abs() % factor).toString().padLeft(digits, '0');
    return '$whole.$frac';
  }

  /// Parses user input like "12", "12.5", "1,234.56" or "12,50" into minor
  /// units. Returns null when the text is not a valid non-negative amount.
  static int? parse(String input, String currencyCode) {
    final text = input.trim().replaceAll(RegExp(r'\s'), '');
    if (text.isEmpty) return null;
    final digits = decimalDigits(currencyCode);

    // Treat the last '.' or ',' as decimal separator when followed by 1-2
    // digits (or up to [digits]); every other separator is grouping.
    final lastSep = text.lastIndexOf(RegExp('[.,]'));
    String wholePart = text;
    String fracPart = '';
    if (lastSep >= 0) {
      final tail = text.substring(lastSep + 1);
      if (tail.isNotEmpty && tail.length <= digits) {
        wholePart = text.substring(0, lastSep);
        fracPart = tail;
      } else if (tail.isEmpty) {
        wholePart = text.substring(0, lastSep);
      }
    }
    wholePart = wholePart.replaceAll(RegExp('[.,]'), '');
    if (wholePart.isEmpty) wholePart = '0';
    if (!RegExp(r'^\d+$').hasMatch(wholePart) ||
        !RegExp(r'^\d*$').hasMatch(fracPart)) {
      return null;
    }
    if (wholePart.length > 13) return null; // guard against overflow
    final whole = int.parse(wholePart);
    final frac = int.parse(fracPart.padRight(digits, '0').ifEmpty('0'));
    return whole * _pow10(digits) + frac;
  }

  static int _pow10(int n) {
    var r = 1;
    for (var i = 0; i < n; i++) {
      r *= 10;
    }
    return r;
  }
}

extension on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
}
