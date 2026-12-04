import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/income_source.dart';
import 'package:payswing/domain/services/income_schedule.dart';

void main() {
  IncomeSource source(
    IncomeFrequency f,
    DateTime? next, {
    bool active = true,
  }) => IncomeSource(
    id: 1,
    name: 'Work',
    expectedAmountMinor: 100000,
    frequency: f,
    nextExpectedDate: next,
    isActive: active,
  );

  test('monthly occurrences step from the anchor without drifting', () {
    final s = source(IncomeFrequency.monthly, DateTime(2026, 1, 31));
    expect(
      IncomeSchedule.occurrences(s, DateTime(2026, 1, 1), DateTime(2026, 5, 1)),
      [
        DateTime(2026, 1, 31),
        DateTime(2026, 2, 28),
        DateTime(2026, 3, 31),
        DateTime(2026, 4, 30),
      ],
    );
  });

  test('regular sources roll a past date forward', () {
    final s = source(IncomeFrequency.biweekly, DateTime(2026, 5, 1));
    expect(
      IncomeSchedule.occurrences(
        s,
        DateTime(2026, 5, 14),
        DateTime(2026, 6, 1),
      ),
      [DateTime(2026, 5, 15), DateTime(2026, 5, 29)],
    );
  });

  test('irregular sources only have their one future date', () {
    final future = source(IncomeFrequency.irregular, DateTime(2026, 5, 20));
    final past = source(IncomeFrequency.irregular, DateTime(2026, 5, 2));
    final range = (DateTime(2026, 5, 14), DateTime(2026, 7, 1));
    expect(IncomeSchedule.occurrences(future, range.$1, range.$2), [
      DateTime(2026, 5, 20),
    ]);
    expect(IncomeSchedule.occurrences(past, range.$1, range.$2), isEmpty);
  });

  test('inactive or undated sources have no occurrences', () {
    final range = (DateTime(2026, 5, 1), DateTime(2026, 7, 1));
    expect(
      IncomeSchedule.occurrences(
        source(IncomeFrequency.monthly, DateTime(2026, 5, 20), active: false),
        range.$1,
        range.$2,
      ),
      isEmpty,
    );
    expect(
      IncomeSchedule.occurrences(
        source(IncomeFrequency.monthly, null),
        range.$1,
        range.$2,
      ),
      isEmpty,
    );
  });

  test('nextIncomeAfter picks the earliest date strictly after today', () {
    final sources = [
      source(IncomeFrequency.monthly, DateTime(2026, 5, 28)),
      source(IncomeFrequency.weekly, DateTime(2026, 5, 14)),
    ];
    expect(
      IncomeSchedule.nextIncomeAfter(sources, DateTime(2026, 5, 14)),
      DateTime(2026, 5, 21),
    );
    expect(
      IncomeSchedule.nextIncomeAfter(const [], DateTime(2026, 5, 14)),
      isNull,
    );
  });

  group('nextExpectedAfterPayment', () {
    final s = source(IncomeFrequency.monthly, DateTime(2026, 5, 28));

    test('on time moves to the following period', () {
      expect(
        IncomeSchedule.nextExpectedAfterPayment(s, DateTime(2026, 5, 28)),
        DateTime(2026, 6, 28),
      );
    });

    test('slightly early still counts as the expected payment', () {
      expect(
        IncomeSchedule.nextExpectedAfterPayment(s, DateTime(2026, 5, 25)),
        DateTime(2026, 6, 28),
      );
    });

    test('an unrelated earlier payment keeps the date', () {
      expect(
        IncomeSchedule.nextExpectedAfterPayment(s, DateTime(2026, 5, 10)),
        DateTime(2026, 5, 28),
      );
    });

    test('a late payment skips past periods', () {
      expect(
        IncomeSchedule.nextExpectedAfterPayment(s, DateTime(2026, 7, 2)),
        DateTime(2026, 7, 28),
      );
    });

    test('irregular payments clear the date', () {
      final irregular = source(
        IncomeFrequency.irregular,
        DateTime(2026, 5, 20),
      );
      expect(
        IncomeSchedule.nextExpectedAfterPayment(
          irregular,
          DateTime(2026, 5, 20),
        ),
        isNull,
      );
    });
  });

  test('monthly equivalents', () {
    expect(
      IncomeSchedule.monthlyEquivalentMinor(
        source(IncomeFrequency.weekly, null),
      ),
      433333,
    );
    expect(
      IncomeSchedule.monthlyEquivalentMinor(
        source(IncomeFrequency.biweekly, null),
      ),
      216666,
    );
  });
}
