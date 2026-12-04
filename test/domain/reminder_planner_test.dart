import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/app_settings.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/recurring_item.dart';
import 'package:payswing/domain/services/reminder_planner.dart';

void main() {
  final now = DateTime(2026, 5, 14, 10);
  const rent = RecurringItem(
    id: 4,
    name: 'Rent',
    amountMinor: 100000,
    frequency: BillFrequency.monthly,
    dueDay: 20,
  );
  const gym = RecurringItem(
    id: 5,
    name: 'Gym',
    amountMinor: 3000,
    frequency: BillFrequency.monthly,
    dueDay: 25,
    isEssential: false,
  );

  test('schedules the next occurrences the day before at 9:00', () {
    final plan = ReminderPlanner.plan(
      bills: const [rent],
      settings: const AppSettings(),
      now: now,
    );
    expect(plan.map((r) => r.fireAt), [
      DateTime(2026, 5, 19, 9),
      DateTime(2026, 6, 19, 9),
      DateTime(2026, 7, 19, 9),
    ]);
    expect(plan.map((r) => r.id), [40, 41, 42]);
    expect(plan.first.title, 'Rent is due tomorrow');
    expect(plan.first.body, contains(r'$1,000.00'));
  });

  test('skips reminders that would fire in the past', () {
    final plan = ReminderPlanner.plan(
      bills: [rent.copyWith(dueDay: 15)],
      settings: const AppSettings(),
      now: now,
    );
    expect(plan.first.fireAt, DateTime(2026, 6, 14, 9));
  });

  test('respects settings, paused bills and Bad month mode', () {
    expect(
      ReminderPlanner.plan(
        bills: const [rent],
        settings: const AppSettings(remindersEnabled: false),
        now: now,
      ),
      isEmpty,
    );
    expect(
      ReminderPlanner.plan(
        bills: [
          rent.copyWith(reminderEnabled: false),
          rent.copyWith(isActive: false),
        ],
        settings: const AppSettings(),
        now: now,
      ),
      isEmpty,
    );
    final badMonth = ReminderPlanner.plan(
      bills: const [rent, gym],
      settings: const AppSettings(badMonthMode: true),
      now: now,
    );
    expect(badMonth.every((r) => r.title.startsWith('Rent')), isTrue);
  });
}
