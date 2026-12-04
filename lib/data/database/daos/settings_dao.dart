import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/settings_table.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [Settings])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.attachedDatabase);

  SimpleSelectStatement<$SettingsTable, SettingsRow> get _row =>
      select(settings)..where((s) => s.id.equals(1));

  Stream<SettingsRow> watch() => _row.watchSingle();

  Future<SettingsRow> get() => _row.getSingle();

  Future<void> save(SettingsCompanion row) =>
      into(settings).insertOnConflictUpdate(row);
}
