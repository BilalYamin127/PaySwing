import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:payswing/app.dart';
import 'package:payswing/core/platform/notification_service.dart';
import 'package:payswing/core/utils/clock.dart';
import 'package:payswing/data/database/app_database.dart';
import 'package:payswing/data/repositories/data_layer.dart';
import 'package:payswing/data/repositories/drift_backup_repository.dart';

/// Captures the Play Store screenshots from the REAL app on a phone or
/// emulator. Run it with store_listing/screenshots/capture.sh.
///
/// It uses the built-in demo data in a throwaway in-memory database, so the
/// data already on the phone is never read or changed, and no reminders are
/// scheduled. The clock is fixed so every run shows the same numbers.
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final now = DateTime(2026, 5, 14, 10);

  testWidgets('store screenshots', (tester) async {
    Intl.defaultLocale = 'en_US';
    await initializeDateFormatting();
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await DriftBackupRepository(db).loadDemoData(now: now);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...dataLayerOverrides(database: db),
          clockProvider.overrideWithValue(() => now),
          notificationServiceProvider.overrideWithValue(_NoReminders()),
        ],
        child: const PaySwingApp(),
      ),
    );

    // Android needs the Flutter surface turned into an image to capture it.
    await binding.convertFlutterSurfaceToImage();

    Future<void> settle() async {
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 100));
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
    }

    Future<void> tap(Finder f) async {
      await tester.tap(f.first);
      await settle();
    }

    Future<void> tab(String label) => tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(label),
      ),
    );

    Future<void> shot(String name) async {
      await settle();
      await binding.takeScreenshot(name);
    }

    await settle();
    await shot('01_home');

    await tap(find.byTooltip('How this is worked out'));
    await shot('02_explain');
    await tester.binding.handlePopRoute(); // system back closes the sheet
    await settle();

    await tap(find.byTooltip('Quick add'));
    await tester.enterText(find.byType(TextField).first, '12.50');
    await shot('03_quick_add');
    await tap(find.byTooltip('Close'));

    await tab('Bills');
    await shot('04_bills');

    await tab('Income');
    await shot('05_income');

    await tab('Insights');
    await shot('06_insights');

    await tab('Today');
    final badMonth = find.text('Bad month mode');
    await tester.ensureVisible(badMonth);
    await settle();
    await tap(badMonth);
    // Back to the top so the lower allowance and the card show together.
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 3000));
    await shot('07_bad_month');

    await tap(find.byTooltip('Settings'));
    await tester.scrollUntilVisible(
      find.text('Delete all data'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await shot('08_your_data');

    await tester.pumpWidget(const SizedBox.shrink());
    await db.close();
  });
}

class _NoReminders implements NotificationService {
  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> replaceAll(List<ScheduledReminder> reminders) async {}
}
