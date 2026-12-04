import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:payswing/core/platform/file_service.dart';
import 'package:payswing/core/platform/notification_service.dart';
import 'package:payswing/core/utils/clock.dart';
import 'package:payswing/data/database/app_database.dart';
import 'package:payswing/data/repositories/data_layer.dart';

import 'fakes.dart';
import 'test_database.dart';

/// A Thursday morning used as "now" across ViewModel tests.
final testNow = DateTime(2026, 5, 14, 10);

class TestApp {
  TestApp._(this.container, this.db, this.notifications, this.files);

  final ProviderContainer container;
  final AppDatabase db;
  final FakeNotificationService notifications;
  final FakeFileService files;

  T read<T>(ProviderListenable<T> provider) => container.read(provider);

  /// Keeps an auto-dispose provider alive for the test and returns its value.
  T listen<T>(ProviderListenable<T> provider) =>
      container.listen(provider, (_, _) {}).read();
}

/// Real Drift repositories on an in-memory database, a frozen clock and
/// fake platform services. Disposed automatically at the end of the test.
TestApp createTestApp({DateTime? now}) {
  final db = newTestDatabase();
  final notifications = FakeNotificationService();
  final files = FakeFileService();
  final container = ProviderContainer.test(
    retry: (_, _) => null,
    overrides: [
      ...dataLayerOverrides(database: db),
      clockProvider.overrideWithValue(() => now ?? testNow),
      notificationServiceProvider.overrideWithValue(notifications),
      fileServiceProvider.overrideWithValue(files),
    ],
  );
  return TestApp._(container, db, notifications, files);
}

/// Lets Drift streams and Riverpod rebuilds settle.
Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 20));
