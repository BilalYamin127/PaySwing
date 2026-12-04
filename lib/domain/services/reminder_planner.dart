import '../../core/platform/notification_service.dart';
import '../../core/utils/date_utils.dart';
import '../../core/utils/money.dart';
import '../entities/app_settings.dart';
import '../entities/recurring_item.dart';
import 'bill_schedule.dart';

/// Decides which bill reminders should be scheduled.
abstract final class ReminderPlanner {
  /// Occurrences scheduled ahead per bill, so reminders keep coming even
  /// if the app is not opened for a while.
  static const occurrencesPerBill = 3;
  static const reminderHour = 9;

  static List<ScheduledReminder> plan({
    required List<RecurringItem> bills,
    required AppSettings settings,
    required DateTime now,
  }) {
    if (!settings.remindersEnabled) return const [];
    final today = DateUtilsX.dateOnly(now);
    final reminders = <ScheduledReminder>[];
    for (final bill in bills) {
      if (!bill.isActive || !bill.reminderEnabled || bill.id == null) continue;
      if (settings.badMonthMode && !bill.isEssential) continue;
      var from = BillSchedule.unpaidWindowStart(bill, today);
      for (var k = 0; k < occurrencesPerBill; k++) {
        final due = BillSchedule.firstOnOrAfter(bill, from);
        from = DateUtilsX.addDays(due, 1);
        final day = DateUtilsX.addDays(due, -settings.reminderDaysBefore);
        final fireAt = DateTime(day.year, day.month, day.day, reminderHour);
        if (!fireAt.isAfter(now)) continue;
        final amount = Money.format(bill.amountMinor, settings.currencyCode);
        final when = switch (settings.reminderDaysBefore) {
          0 => 'today',
          1 => 'tomorrow',
          final n => 'in $n days',
        };
        reminders.add(
          ScheduledReminder(
            id: bill.id! * 10 + k,
            title: '${bill.name} is due $when',
            body: '$amount due. Tap to open PaySwing.',
            fireAt: fireAt,
          ),
        );
      }
    }
    return reminders;
  }
}
