import '../../core/constants/app_constants.dart';
import '../../core/errors/app_failure.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../database/daos/settings_dao.dart';
import '../models/mappers.dart';
import 'storage_guard.dart';

class DriftSettingsRepository implements SettingsRepository {
  DriftSettingsRepository(this._dao);

  final SettingsDao _dao;

  @override
  Stream<AppSettings> watch() =>
      _dao.watch().map((r) => r.toEntity()).guarded();

  @override
  Future<AppSettings> get() =>
      guardStorage(() async => (await _dao.get()).toEntity());

  @override
  Future<void> save(AppSettings settings) => guardStorage(() async {
    if (settings.bufferPercent < 0 ||
        settings.bufferPercent > AppConstants.maxBufferPercent) {
      throw const ValidationFailure('Buffer must be between 0% and 100%.');
    }
    if (settings.currencyCode.length != 3) {
      throw const ValidationFailure('Choose a valid currency.');
    }
    if (settings.reminderDaysBefore < 0 || settings.reminderDaysBefore > 14) {
      throw const ValidationFailure('Reminder must be 0 to 14 days before.');
    }
    await _dao.save(settings.toCompanion());
  });
}
