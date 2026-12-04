import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/income_source.dart';
import 'package:payswing/domain/services/income_forecast.dart';

void main() {
  test('lists expected payments in the next 30 days with history range', () {
    final forecast = IncomeForecast.build(
      sources: [
        IncomeSource(
          id: 1,
          name: 'Driving',
          expectedAmountMinor: 25000,
          frequency: IncomeFrequency.weekly,
          nextExpectedDate: DateTime(2026, 5, 15),
        ),
        IncomeSource(
          id: 2,
          name: 'Clients',
          expectedAmountMinor: 200000,
          frequency: IncomeFrequency.monthly,
          nextExpectedDate: DateTime(2026, 5, 28),
        ),
      ],
      recentMonthlyIncomeMinor: const [0, 150000, 250000],
      now: DateTime(2026, 5, 14, 9),
    );
    expect(forecast.upcoming.map((p) => p.date), [
      DateTime(2026, 5, 15),
      DateTime(2026, 5, 22),
      DateTime(2026, 5, 28),
      DateTime(2026, 5, 29),
      DateTime(2026, 6, 5),
      DateTime(2026, 6, 12),
    ]);
    expect(forecast.expectedTotalMinor, 25000 * 5 + 200000);
    expect(forecast.lowestMonthMinor, 150000);
    expect(forecast.highestMonthMinor, 250000);
    expect(forecast.averageMonthMinor, 200000);
  });

  test('no history gives no range', () {
    final f = IncomeForecast.build(
      sources: const [],
      recentMonthlyIncomeMinor: const [0, 0, 0],
      now: DateTime(2026, 5, 14),
    );
    expect(f.hasHistory, isFalse);
    expect(f.lowestMonthMinor, isNull);
    expect(f.upcoming, isEmpty);
  });
}
