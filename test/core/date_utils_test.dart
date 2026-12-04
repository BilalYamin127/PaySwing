import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/core/utils/date_utils.dart';

void main() {
  test('daysBetween counts calendar days', () {
    expect(
      DateUtilsX.daysBetween(DateTime(2026, 3, 1, 23), DateTime(2026, 3, 2, 1)),
      1,
    );
    expect(
      DateUtilsX.daysBetween(DateTime(2026, 3, 5), DateTime(2026, 3, 5)),
      0,
    );
    expect(
      DateUtilsX.daysBetween(DateTime(2026, 3, 5), DateTime(2026, 3, 1)),
      -4,
    );
  });

  test('clampedDate clamps to month length', () {
    expect(DateUtilsX.clampedDate(2026, 2, 31), DateTime(2026, 2, 28));
    expect(DateUtilsX.clampedDate(2028, 2, 31), DateTime(2028, 2, 29));
    expect(DateUtilsX.clampedDate(2026, 13, 5), DateTime(2027, 1, 5));
  });

  test('addMonths keeps day where possible', () {
    expect(
      DateUtilsX.addMonths(DateTime(2026, 1, 31), 1),
      DateTime(2026, 2, 28),
    );
    expect(
      DateUtilsX.addMonths(DateTime(2026, 11, 15), 2),
      DateTime(2027, 1, 15),
    );
  });
}
