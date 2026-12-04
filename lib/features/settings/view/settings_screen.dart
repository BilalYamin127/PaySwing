import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/router/routes.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/feedback.dart';
import '../../../domain/entities/app_settings.dart';
import '../../../domain/entities/enums.dart';
import '../viewmodel/data_management_view_model.dart';
import '../viewmodel/settings_view_model.dart';
import 'settings_dialogs.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsViewModelProvider);
    final busy = ref.watch(dataManagementViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        bottom: busy
            ? const PreferredSize(
                preferredSize: Size.fromHeight(4),
                child: LinearProgressIndicator(),
              )
            : null,
      ),
      body: AsyncValueView(
        value: settings,
        onRetry: () => ref.invalidate(settingsViewModelProvider),
        data: (s) => _SettingsList(settings: s, busy: busy),
      ),
    );
  }
}

class _SettingsList extends ConsumerWidget {
  const _SettingsList({required this.settings, required this.busy});

  final AppSettings settings;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(settingsViewModelProvider.notifier);
    final data = ref.read(dataManagementViewModelProvider.notifier);
    final s = settings;
    Future<void> report(Future<String?> action) async {
      final error = await action;
      if (context.mounted) reportResult(context, error);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
      children: [
        const SectionHeader('Money'),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.currency_exchange),
                title: const Text('Currency'),
                subtitle: Text(s.currencyCode),
                onTap: () async {
                  final code = await pickCurrency(context, s.currencyCode);
                  if (code != null) await report(vm.setCurrency(code));
                },
              ),
              ListTile(
                leading: const Icon(Icons.account_balance_wallet_outlined),
                title: const Text('Starting balance'),
                subtitle: Text(
                  '${Money.format(s.startingBalanceMinor, s.currencyCode)}. '
                  'Money you had before you started recording.',
                ),
                onTap: () async {
                  final minor = await editStartingBalance(context, s);
                  if (minor != null) {
                    await report(vm.setStartingBalanceMinor(minor));
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.savings_outlined),
                title: const Text('Buffer size'),
                subtitle: Text(
                  '${s.bufferPercent}% of your lowest month in the last 3 months',
                ),
                onTap: () async {
                  final percent = await pickBufferPercent(
                    context,
                    s.bufferPercent,
                  );
                  if (percent != null) {
                    await report(vm.setBufferPercent(percent));
                  }
                },
              ),
              SwitchListTile(
                secondary: const Icon(Icons.shield_outlined),
                title: const Text('Bad month mode'),
                subtitle: const Text(
                  'Leave non-essential bills out of your plan',
                ),
                value: s.badMonthMode,
                onChanged: (v) => report(vm.setBadMonthMode(v)),
              ),
              ListTile(
                leading: const Icon(Icons.category_outlined),
                title: const Text('Categories'),
                subtitle: const Text('Choose what counts as essential'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.categories),
              ),
            ],
          ),
        ),
        const SectionHeader('Reminders'),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.notifications_outlined),
                title: const Text('Bill reminders'),
                subtitle: const Text(
                  'A notification at 9:00 before a bill is due',
                ),
                value: s.remindersEnabled,
                onChanged: (v) => report(vm.setRemindersEnabled(v)),
              ),
              ListTile(
                enabled: s.remindersEnabled,
                leading: const Icon(Icons.schedule),
                title: const Text('Remind me'),
                trailing: DropdownButton<int>(
                  value: s.reminderDaysBefore,
                  underline: const SizedBox.shrink(),
                  onChanged: s.remindersEnabled
                      ? (v) => v == null
                            ? null
                            : report(vm.setReminderDaysBefore(v))
                      : null,
                  items: [
                    for (final d in const [0, 1, 2, 3, 7])
                      DropdownMenuItem(
                        value: d,
                        child: Text(switch (d) {
                          0 => 'On the day',
                          1 => '1 day before',
                          _ => '$d days before',
                        }),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SectionHeader('Appearance'),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SegmentedButton<AppThemeMode>(
              segments: const [
                ButtonSegment(
                  value: AppThemeMode.system,
                  label: Text('System'),
                ),
                ButtonSegment(value: AppThemeMode.light, label: Text('Light')),
                ButtonSegment(value: AppThemeMode.dark, label: Text('Dark')),
              ],
              selected: {s.themeMode},
              onSelectionChanged: (v) => report(vm.setThemeMode(v.first)),
            ),
          ),
        ),
        const SectionHeader('Your data'),
        Text(
          'Everything is stored only on this phone. Export a backup now and '
          'then, so you can restore it on a new phone.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              ListTile(
                enabled: !busy,
                leading: const Icon(Icons.download_outlined),
                title: const Text('Export data'),
                subtitle: const Text('Save a backup file (JSON) to your phone'),
                onTap: () async {
                  final message = await data.exportToDevice();
                  if (context.mounted) showMessage(context, message);
                },
              ),
              ListTile(
                enabled: !busy,
                leading: const Icon(Icons.share_outlined),
                title: const Text('Share backup'),
                subtitle: const Text('Send the backup file to another app'),
                onTap: () => report(data.shareBackup()),
              ),
              ListTile(
                enabled: !busy,
                leading: const Icon(Icons.upload_outlined),
                title: const Text('Import data'),
                subtitle: const Text(
                  'Restore from a backup file. Replaces current data',
                ),
                onTap: () => importBackup(context, ref),
              ),
              ListTile(
                enabled: !busy,
                leading: Icon(
                  Icons.delete_forever_outlined,
                  color: Theme.of(context).colorScheme.error,
                ),
                title: Text(
                  'Delete all data',
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                subtitle: const Text('Start again from scratch'),
                onTap: () => deleteAllData(context, ref),
              ),
              if (kDebugMode)
                ListTile(
                  enabled: !busy,
                  leading: const Icon(Icons.science_outlined),
                  title: const Text('Load demo data'),
                  subtitle: const Text(
                    'Debug builds only. Replaces current data',
                  ),
                  onTap: () => report(data.loadDemoData()),
                ),
            ],
          ),
        ),
        const SectionHeader('About'),
        const Card(
          child: ListTile(
            leading: Icon(Icons.lock_outline),
            title: Text('${AppConstants.appName} ${AppConstants.version}'),
            subtitle: Text(
              'Works offline. No accounts, no ads, no tracking. '
              'Your data never leaves this phone unless you export it.',
            ),
          ),
        ),
      ],
    );
  }
}
