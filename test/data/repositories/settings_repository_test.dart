import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/core/errors/app_failure.dart';
import 'package:payswing/data/database/app_database.dart';
import 'package:payswing/data/database/daos/settings_dao.dart';
import 'package:payswing/data/repositories/drift_settings_repository.dart';
import 'package:payswing/domain/entities/app_settings.dart';
import 'package:payswing/domain/entities/enums.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late DriftSettingsRepository repo;

  setUp(() {
    db = newTestDatabase();
    repo = DriftSettingsRepository(SettingsDao(db));
  });
  tearDown(() => db.close());

  test('defaults match the entity defaults', () async {
    expect(await repo.get(), const AppSettings());
  });

  test('save persists every field', () async {
    const updated = AppSettings(
      currencyCode: 'PKR',
      bufferPercent: 35,
      startingBalanceMinor: 1234500,
      badMonthMode: true,
      onboardingComplete: true,
      themeMode: AppThemeMode.dark,
      remindersEnabled: false,
      reminderDaysBefore: 3,
    );
    await repo.save(updated);
    expect(await repo.watch().first, updated);
  });

  test('rejects invalid values', () async {
    expect(
      () => repo.save(const AppSettings(bufferPercent: 101)),
      throwsA(isA<ValidationFailure>()),
    );
    expect(
      () => repo.save(const AppSettings(currencyCode: 'DOLLARS')),
      throwsA(isA<ValidationFailure>()),
    );
  });
}
