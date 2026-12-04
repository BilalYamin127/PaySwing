import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/repositories/repository_providers.dart';
import 'package:payswing/features/settings/viewmodel/settings_view_model.dart';

import '../helpers/test_container.dart';

void main() {
  late TestApp app;
  setUp(() => app = createTestApp());

  Future<SettingsViewModel> open() async {
    app.listen(settingsViewModelProvider);
    await app.read(settingsViewModelProvider.future);
    return app.read(settingsViewModelProvider.notifier);
  }

  Future<void> expectSaved(Future<String?> action) async {
    expect(await action, isNull);
    await settle();
  }

  test('setters persist settings', () async {
    final vm = await open();
    await expectSaved(vm.setCurrency('PKR'));
    await expectSaved(vm.setBufferPercent(30));
    await expectSaved(vm.setThemeMode(AppThemeMode.dark));
    await expectSaved(vm.setBadMonthMode(true));
    await expectSaved(vm.setReminderDaysBefore(2));
    await expectSaved(vm.setStartingBalance('12,500.50'));
    final s = await app.read(settingsRepositoryProvider).get();
    expect(s.currencyCode, 'PKR');
    expect(s.bufferPercent, 30);
    expect(s.themeMode, AppThemeMode.dark);
    expect(s.badMonthMode, isTrue);
    expect(s.reminderDaysBefore, 2);
    expect(s.startingBalanceMinor, 1250050);
    expect(
      (await app.read(settingsViewModelProvider.future)).currencyCode,
      'PKR',
    );
  });

  test('invalid values return a message and change nothing', () async {
    final vm = await open();
    expect(await vm.setStartingBalance('abc'), 'Enter a valid amount.');
    expect(
      await vm.setBufferPercent(150),
      'Buffer must be between 0% and 100%.',
    );
    final s = await app.read(settingsRepositoryProvider).get();
    expect(s.bufferPercent, 20);
    expect(s.startingBalanceMinor, 0);
  });

  test('turning reminders on needs permission', () async {
    final vm = await open();
    await expectSaved(vm.setRemindersEnabled(false));
    app.notifications.allowPermission = false;
    expect(await vm.setRemindersEnabled(true), contains('blocked'));
    expect(
      (await app.read(settingsRepositoryProvider).get()).remindersEnabled,
      isFalse,
    );
    app.notifications.allowPermission = true;
    await expectSaved(vm.setRemindersEnabled(true));
    expect(
      (await app.read(settingsRepositoryProvider).get()).remindersEnabled,
      isTrue,
    );
  });
}
