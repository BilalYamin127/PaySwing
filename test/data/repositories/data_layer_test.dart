import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/data/repositories/data_layer.dart';
import 'package:payswing/data/repositories/drift_settings_repository.dart';
import 'package:payswing/domain/repositories/repository_providers.dart';

import '../../helpers/test_database.dart';

void main() {
  test(
    'dataLayerOverrides binds every repository to the given database',
    () async {
      final db = newTestDatabase();
      final container = ProviderContainer(
        overrides: dataLayerOverrides(database: db),
      );
      addTearDown(() async {
        container.dispose();
        await db.close();
      });

      expect(
        container.read(settingsRepositoryProvider),
        isA<DriftSettingsRepository>(),
      );
      container
        ..read(transactionRepositoryProvider)
        ..read(categoryRepositoryProvider)
        ..read(incomeSourceRepositoryProvider)
        ..read(recurringItemRepositoryProvider);
      expect(
        (await container.read(settingsRepositoryProvider).get()).currencyCode,
        'USD',
      );
    },
  );

  test('unbound repository providers fail loudly', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(() => container.read(settingsRepositoryProvider), throwsA(anything));
  });
}
