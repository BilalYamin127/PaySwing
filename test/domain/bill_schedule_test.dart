import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/recurring_item.dart';
import 'package:payswing/domain/services/bill_schedule.dart';

void main() {
  RecurringItem bill(
    BillFrequency f,
    int day, {
    int? month,
    DateTime? lastPaid,
  }) => RecurringItem(
    id: 1,
    name: 'Bill',
    amountMinor: 1000,
    frequency: f,
    dueDay: day,
    dueMonth: month,
    lastPaidDueDate: lastPaid,
  );

  group('firstOnOrAfter', () {
    test('monthly, same month or next', () {
      final b = bill(BillFrequency.monthly, 15);
      expect(
        BillSchedule.firstOnOrAfter(b, DateTime(2026, 5, 10)),
        DateTime(2026, 5, 15),
      );
      expect(
        BillSchedule.firstOnOrAfter(b, DateTime(2026, 5, 15)),
        DateTime(2026, 5, 15),
      );
      expect(
        BillSchedule.firstOnOrAfter(b, DateTime(2026, 5, 16)),
        DateTime(2026, 6, 15),
      );
    });

    test('monthly on the 31st clamps to short months', () {
      final b = bill(BillFrequency.monthly, 31);
      expect(
        BillSchedule.firstOnOrAfter(b, DateTime(2026, 2, 2)),
        DateTime(2026, 2, 28),
      );
      expect(
        BillSchedule.firstOnOrAfter(b, DateTime(2026, 3, 1)),
        DateTime(2026, 3, 31),
      );
    });

    test('weekly uses ISO weekday', () {
      final friday = bill(BillFrequency.weekly, DateTime.friday);
      // 2026-05-14 is a Thursday.
      expect(
        BillSchedule.firstOnOrAfter(friday, DateTime(2026, 5, 14)),
        DateTime(2026, 5, 15),
      );
      expect(
        BillSchedule.firstOnOrAfter(friday, DateTime(2026, 5, 15)),
        DateTime(2026, 5, 15),
      );
    });

    test('yearly rolls to next year once passed', () {
      final b = bill(BillFrequency.yearly, 3, month: 4);
      expect(
        BillSchedule.firstOnOrAfter(b, DateTime(2026, 2, 1)),
        DateTime(2026, 4, 3),
      );
      expect(
        BillSchedule.firstOnOrAfter(b, DateTime(2026, 5, 1)),
        DateTime(2027, 4, 3),
      );
    });
  });

  test('occurrences lists every due date in range', () {
    final b = bill(BillFrequency.weekly, DateTime.monday);
    final occ = BillSchedule.occurrences(
      b,
      DateTime(2026, 5, 1),
      DateTime(2026, 5, 19),
    );
    expect(occ, [
      DateTime(2026, 5, 4),
      DateTime(2026, 5, 11),
      DateTime(2026, 5, 18),
    ]);
  });

  group('unpaid', () {
    final today = DateTime(2026, 5, 14);

    test('a recent missed due date counts as overdue', () {
      final b = bill(BillFrequency.monthly, 10);
      final next = BillSchedule.nextUnpaid(b, today);
      expect(next.dueDate, DateTime(2026, 5, 10));
      expect(next.isOverdue(today), isTrue);
    });

    test('due dates older than the overdue window are ignored', () {
      final b = bill(BillFrequency.monthly, 1);
      expect(BillSchedule.nextUnpaid(b, today).dueDate, DateTime(2026, 6, 1));
    });

    test('paid occurrences are skipped', () {
      final b = bill(
        BillFrequency.monthly,
        10,
        lastPaid: DateTime(2026, 5, 10),
      );
      expect(BillSchedule.nextUnpaid(b, today).dueDate, DateTime(2026, 6, 10));
      expect(
        BillSchedule.unpaidBefore(b, today, DateTime(2026, 6, 1)),
        isEmpty,
      );
    });

    test('unpaidBefore includes overdue and upcoming before the limit', () {
      final b = bill(BillFrequency.weekly, DateTime.tuesday);
      final due = BillSchedule.unpaidBefore(b, today, DateTime(2026, 5, 27));
      expect(due.map((o) => o.dueDate), [
        DateTime(2026, 5, 12),
        DateTime(2026, 5, 19),
        DateTime(2026, 5, 26),
      ]);
    });
  });

  test('monthly equivalent', () {
    expect(
      BillSchedule.monthlyEquivalentMinor(bill(BillFrequency.weekly, 1)),
      4333,
    );
    expect(
      BillSchedule.monthlyEquivalentMinor(
        bill(BillFrequency.yearly, 1, month: 1),
      ),
      83,
    );
  });
}
