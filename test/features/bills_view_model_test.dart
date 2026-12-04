import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/app_settings.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/recurring_item.dart';
import 'package:payswing/domain/repositories/repository_providers.dart';
import 'package:payswing/features/bills/model/bill_view.dart';
import 'package:payswing/features/bills/viewmodel/bills_view_model.dart';
import 'package:payswing/features/bills/viewmodel/reminder_sync.dart';

import '../helpers/test_container.dart';

void main() {
  late TestApp app;
  setUp(() => app = createTestApp());

  Future<BillsState> bills() async {
    app.listen(billsViewModelProvider);
    await settle();
    return app.read(billsViewModelProvider.future);
  }

  RecurringItem monthly(
    String name,
    int day, {
    bool essential = true,
    int amount = 1000,
  }) => RecurringItem(
    name: name,
    amountMinor: amount,
    frequency: BillFrequency.monthly,
    dueDay: day,
    isEssential: essential,
  );

  test('empty list to start', () async {
    final s = await bills();
    expect(s.bills, isEmpty);
    expect(s.monthlyTotalMinor, 0);
  });

  test(
    'saving adds a bill and asks for notification permission once',
    () async {
      await bills();
      final vm = app.read(billsViewModelProvider.notifier);
      expect(await vm.save(monthly('Rent', 1, amount: 90000)), isNull);
      expect(app.notifications.permissionRequests, 1);
      final s = await bills();
      expect(s.bills.single.item.name, 'Rent');
      expect(s.monthlyTotalMinor, 90000);

      // Editing does not ask again.
      await vm.save(s.bills.single.item.copyWith(amountMinor: 95000));
      expect(app.notifications.permissionRequests, 1);
      expect((await bills()).monthlyTotalMinor, 95000);
    },
  );

  test('invalid bills return a message', () async {
    await bills();
    final error = await app
        .read(billsViewModelProvider.notifier)
        .save(monthly('', 1));
    expect(error, 'Name cannot be empty.');
  });

  test(
    'statuses and order: overdue, due soon, upcoming, trimmed, paused',
    () async {
      final repo = app.read(recurringItemRepositoryProvider);
      await repo.add(monthly('Upcoming', 28));
      await repo.add(monthly('Overdue', 12));
      await repo.add(monthly('Soon', 16));
      await repo.add(monthly('Gym', 15, essential: false));
      await repo.add(monthly('Paused', 20).copyWith(isActive: false));
      await app
          .read(settingsRepositoryProvider)
          .save(const AppSettings(badMonthMode: true));

      final s = await bills();
      expect(s.bills.map((b) => (b.item.name, b.status)), [
        ('Overdue', BillStatus.overdue),
        ('Soon', BillStatus.dueSoon),
        ('Upcoming', BillStatus.upcoming),
        ('Gym', BillStatus.trimmed),
        ('Paused', BillStatus.paused),
      ]);
      expect(s.bills.first.daysUntilDue, -2);
      expect(s.monthlyTotalMinor, 3000);
    },
  );

  test('markPaid moves the bill to its next due date', () async {
    await app
        .read(recurringItemRepositoryProvider)
        .add(monthly('Phone', 12, amount: 4500));
    final vm = app.read(billsViewModelProvider.notifier);
    final bill = (await bills()).bills.single;
    expect(await vm.markPaid(bill, amountMinor: 4700), isNull);
    final after = (await bills()).bills.single;
    expect(after.next.dueDate, DateTime(2026, 6, 12));
    expect(after.status, BillStatus.upcoming);
    final tx = (await app.read(transactionRepositoryProvider).getAll()).single;
    expect(tx.amountMinor, 4700);
  });

  test('pause and delete', () async {
    await app.read(recurringItemRepositoryProvider).add(monthly('Gym', 20));
    final vm = app.read(billsViewModelProvider.notifier);
    final bill = (await bills()).bills.single;
    await vm.setActive(bill.item, false);
    expect((await bills()).bills.single.status, BillStatus.paused);
    await vm.delete(bill.item.id!);
    expect((await bills()).bills, isEmpty);
  });

  test('reminder sync schedules reminders for bills', () async {
    await app.read(recurringItemRepositoryProvider).add(monthly('Rent', 20));
    app.listen(reminderSyncProvider);
    expect(await app.read(reminderSyncProvider.future), 3);
    expect(app.notifications.scheduled.first.title, 'Rent is due tomorrow');

    await app
        .read(settingsRepositoryProvider)
        .save(const AppSettings(remindersEnabled: false));
    await settle();
    expect(await app.read(reminderSyncProvider.future), 0);
    expect(app.notifications.scheduled, isEmpty);
  });
}
