import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'domain/entities/enums.dart';
import 'domain/providers/app_data_providers.dart';
import 'features/bills/viewmodel/reminder_sync.dart';

class PaySwingApp extends ConsumerWidget {
  const PaySwingApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final mode = ref.watch(
      settingsStreamProvider.select((s) => s.value?.themeMode),
    );
    // Keeps bill reminders scheduled for as long as the app runs.
    ref.listen(reminderSyncProvider, (_, _) {});

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: switch (mode) {
        AppThemeMode.light => ThemeMode.light,
        AppThemeMode.dark => ThemeMode.dark,
        _ => ThemeMode.system,
      },
      routerConfig: router,
    );
  }
}
