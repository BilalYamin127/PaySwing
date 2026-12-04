import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/platform/notification_service.dart';
import '../../../core/utils/clock.dart';
import '../../../domain/providers/app_data_providers.dart';
import '../../../domain/services/reminder_planner.dart';

part 'reminder_sync.g.dart';

/// Keeps scheduled bill reminders in step with bills and settings. The app
/// listens to this for its whole life; the value is the number scheduled.
@Riverpod(keepAlive: true)
class ReminderSync extends _$ReminderSync {
  @override
  Future<int> build() async {
    final settingsF = ref.watch(settingsStreamProvider.future);
    final billsF = ref.watch(billsStreamProvider.future);
    final plan = ReminderPlanner.plan(
      bills: await billsF,
      settings: await settingsF,
      now: ref.read(clockProvider)(),
    );
    await ref.read(notificationServiceProvider).replaceAll(plan);
    return plan.length;
  }
}
