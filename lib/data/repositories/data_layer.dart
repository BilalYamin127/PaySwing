import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;

import '../../domain/repositories/repository_providers.dart';
import '../database/app_database.dart';
import '../database/daos/categories_dao.dart';
import '../database/daos/income_sources_dao.dart';
import '../database/daos/recurring_items_dao.dart';
import '../database/daos/settings_dao.dart';
import '../database/daos/transactions_dao.dart';
import 'drift_backup_repository.dart';
import 'drift_category_repository.dart';
import 'drift_income_source_repository.dart';
import 'drift_recurring_item_repository.dart';
import 'drift_settings_repository.dart';
import 'drift_transaction_repository.dart';

/// Binds the domain repository providers to the Drift implementations.
/// Pass a [database] to use a specific one (tests use an in-memory db).
List<Override> dataLayerOverrides({AppDatabase? database}) {
  AppDatabase db(Ref ref) => database ?? ref.watch(appDatabaseProvider);
  return [
    if (database != null) appDatabaseProvider.overrideWithValue(database),
    transactionRepositoryProvider.overrideWith(
      (ref) => DriftTransactionRepository(TransactionsDao(db(ref))),
    ),
    categoryRepositoryProvider.overrideWith(
      (ref) => DriftCategoryRepository(CategoriesDao(db(ref))),
    ),
    incomeSourceRepositoryProvider.overrideWith(
      (ref) => DriftIncomeSourceRepository(IncomeSourcesDao(db(ref))),
    ),
    recurringItemRepositoryProvider.overrideWith(
      (ref) => DriftRecurringItemRepository(RecurringItemsDao(db(ref))),
    ),
    settingsRepositoryProvider.overrideWith(
      (ref) => DriftSettingsRepository(SettingsDao(db(ref))),
    ),
    backupRepositoryProvider.overrideWith(
      (ref) => DriftBackupRepository(db(ref)),
    ),
  ];
}
