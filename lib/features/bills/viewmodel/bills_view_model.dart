import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/platform/notification_service.dart';
import '../../../core/utils/action_result.dart';
import '../../../core/utils/clock.dart';
import '../../../core/utils/date_utils.dart';
import '../../../domain/entities/category.dart';
import '../../../domain/entities/recurring_item.dart';
import '../../../domain/providers/app_data_providers.dart';
import '../../../domain/repositories/repository_providers.dart';
import '../../../domain/services/bill_schedule.dart';
import '../model/bill_view.dart';

part 'bills_view_model.freezed.dart';
part 'bills_view_model.g.dart';

@freezed
abstract class BillsState with _$BillsState {
  const factory BillsState({
    required DateTime today,
    required List<BillView> bills,

    /// Average monthly cost of active bills that are not trimmed.
    required int monthlyTotalMinor,
    required String currencyCode,
    required bool badMonthMode,
    required bool remindersEnabled,
    required Map<int, Category> categories,
  }) = _BillsState;
}

@riverpod
class BillsViewModel extends _$BillsViewModel {
  static const dueSoonDays = 3;

  @override
  Future<BillsState> build() async {
    final today = DateUtilsX.dateOnly(ref.watch(clockProvider)());
    final billsF = ref.watch(billsStreamProvider.future);
    final settingsF = ref.watch(settingsStreamProvider.future);
    final categoriesF = ref.watch(categoriesStreamProvider.future);
    final bills = await billsF;
    final settings = await settingsF;

    BillStatus statusOf(RecurringItem b, int days) {
      if (!b.isActive) return BillStatus.paused;
      if (settings.badMonthMode && !b.isEssential) return BillStatus.trimmed;
      if (days < 0) return BillStatus.overdue;
      if (days <= dueSoonDays) return BillStatus.dueSoon;
      return BillStatus.upcoming;
    }

    final views =
        [
          for (final b in bills)
            () {
              final next = BillSchedule.nextUnpaid(b, today);
              final days = DateUtilsX.daysBetween(today, next.dueDate);
              return BillView(
                item: b,
                next: next,
                status: statusOf(b, days),
                daysUntilDue: days,
              );
            }(),
        ]..sort((a, b) {
          final byStatus = a.status.index.compareTo(b.status.index);
          return byStatus != 0
              ? byStatus
              : a.next.dueDate.compareTo(b.next.dueDate);
        });

    return BillsState(
      today: today,
      bills: views,
      monthlyTotalMinor: views
          .where(
            (v) =>
                v.status != BillStatus.paused && v.status != BillStatus.trimmed,
          )
          .fold(0, (s, v) => s + BillSchedule.monthlyEquivalentMinor(v.item)),
      currencyCode: settings.currencyCode,
      badMonthMode: settings.badMonthMode,
      remindersEnabled: settings.remindersEnabled,
      categories: (await categoriesF).byId(),
    );
  }

  /// Adds a new bill or updates an existing one.
  Future<String?> save(RecurringItem item) => runAction(() async {
    final repo = ref.read(recurringItemRepositoryProvider);
    if (item.id == null) {
      await repo.add(item);
      final settings = await ref.read(settingsStreamProvider.future);
      if (settings.remindersEnabled && item.reminderEnabled) {
        // First chance to ask, at the moment reminders become useful.
        await ref.read(notificationServiceProvider).requestPermission();
      }
    } else {
      await repo.update(item);
    }
  });

  Future<String?> delete(int id) =>
      runAction(() => ref.read(recurringItemRepositoryProvider).delete(id));

  Future<String?> setActive(RecurringItem item, bool active) => runAction(
    () => ref
        .read(recurringItemRepositoryProvider)
        .update(item.copyWith(isActive: active)),
  );

  /// Marks the bill's next unpaid occurrence as paid today.
  Future<String?> markPaid(BillView bill, {int? amountMinor}) => runAction(
    () => ref
        .read(recurringItemRepositoryProvider)
        .markPaid(
          bill.item,
          dueDate: bill.next.dueDate,
          paidOn: ref.read(clockProvider)(),
          amountMinor: amountMinor,
        ),
  );
}
