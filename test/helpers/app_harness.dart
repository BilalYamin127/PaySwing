import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:payswing/app.dart';
import 'package:payswing/core/platform/file_service.dart';
import 'package:payswing/core/platform/notification_service.dart';
import 'package:payswing/core/utils/clock.dart';
import 'package:payswing/data/database/app_database.dart';
import 'package:payswing/data/repositories/data_layer.dart';
import 'package:payswing/data/database/daos/settings_dao.dart';
import 'package:payswing/data/repositories/drift_backup_repository.dart';
import 'package:payswing/data/repositories/drift_settings_repository.dart';
import 'package:payswing/domain/entities/app_settings.dart';

import 'fakes.dart';
import 'test_container.dart';
import 'test_database.dart';

/// Runs the whole app on an in-memory database with a frozen clock.
class AppHarness {
  AppHarness(this.tester, this.db);

  final WidgetTester tester;
  final AppDatabase db;
  final notifications = FakeNotificationService();
  final files = FakeFileService();

  /// Seeds [demo] data (or just finishes onboarding) and shows the app.
  static Future<AppHarness> start(
    WidgetTester tester, {
    bool demo = false,
    bool onboarded = true,
    Size size = const Size(412, 915),
  }) async {
    tester.view.physicalSize = size * tester.view.devicePixelRatio;
    addTearDown(tester.view.reset);

    final db = newTestDatabase();
    await tester.runAsync(() async {
      final backup = DriftBackupRepository(db);
      if (demo) {
        await backup.loadDemoData(now: testNow);
      } else if (onboarded) {
        await DriftSettingsRepository(SettingsDao(db))
            .save(const AppSettings(onboardingComplete: true));
      }
    });
    final h = AppHarness(tester, db);
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          ...dataLayerOverrides(database: db),
          clockProvider.overrideWithValue(() => testNow),
          notificationServiceProvider.overrideWithValue(h.notifications),
          fileServiceProvider.overrideWithValue(h.files),
        ],
        child: const PaySwingApp(),
      ),
    );
    await h.settle();
    // Unmount so Drift stream subscriptions are cancelled. The in-memory
    // database is left for garbage collection: closing it inside the test's
    // fake-async zone can hang.
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero); // flush Drift's close timer
    });
    return h;
  }

  /// Lets database queries finish and the UI rebuild.
  /// Uses a bounded number of pumps (a loading spinner never "settles").
  Future<void> settle() async {
    for (var i = 0; i < 12; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> tap(Finder finder) async {
    await tester.tap(finder);
    await settle();
  }

  Future<void> openTab(String label) => tap(
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label)),
  );

  T read<T>(ProviderListenable<T> provider) =>
      ProviderScope.containerOf(tester.element(find.byType(PaySwingApp)))
          .read(provider);
}

/// Loads Roboto and Material Icons so rendered previews show real text.
Future<void> loadRealFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'] ?? '/opt/flutter';
  final dir = '$root/bin/cache/artifacts/material_fonts';
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final f in files) {
      final bytes = File('$dir/$f').readAsBytesSync();
      loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    }
    await loader.load();
  }

  await load('Roboto', [
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
    'Roboto-Light.ttf',
  ]);
  await load('MaterialIcons', ['MaterialIcons-Regular.otf']);
}
