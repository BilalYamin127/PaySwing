import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/core/utils/money.dart';

void main() {
  group('Money.parse', () {
    test('parses whole and decimal amounts into minor units', () {
      expect(Money.parse('12', 'USD'), 1200);
      expect(Money.parse('12.5', 'USD'), 1250);
      expect(Money.parse('12.05', 'USD'), 1205);
      expect(Money.parse('1,234.56', 'USD'), 123456);
      expect(Money.parse('12,50', 'EUR'), 1250);
      expect(Money.parse('.75', 'USD'), 75);
    });

    test('handles zero-decimal currencies', () {
      expect(Money.parse('1500', 'JPY'), 1500);
      expect(Money.parse('1,500', 'JPY'), 1500);
    });

    test('rejects invalid input', () {
      expect(Money.parse('', 'USD'), isNull);
      expect(Money.parse('abc', 'USD'), isNull);
      expect(Money.parse('-5', 'USD'), isNull);
    });
  });

  group('Money.format', () {
    test('formats minor units with currency', () {
      expect(Money.format(123456, 'USD'), r'$1,234.56');
      expect(Money.format(0, 'USD'), r'$0.00');
      expect(Money.format(1500, 'JPY'), contains('1,500'));
    });

    test('toInputText round-trips through parse', () {
      for (final v in [0, 5, 1205, 999999]) {
        expect(Money.parse(Money.toInputText(v, 'USD'), 'USD'), v);
      }
    });
  });
}
