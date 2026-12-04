import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'backup_repository.dart';
import 'category_repository.dart';
import 'income_source_repository.dart';
import 'recurring_item_repository.dart';
import 'settings_repository.dart';
import 'transaction_repository.dart';

part 'repository_providers.g.dart';

// The domain only declares which repositories exist. The data layer binds
// implementations with `dataLayerOverrides()` in main.dart, and tests bind
// fakes, so storage can be swapped (for example for web) without touching
// any ViewModel.

Never _unbound(String name) => throw UnimplementedError(
  '$name is not bound. Override it in ProviderScope.',
);

@Riverpod(keepAlive: true)
TransactionRepository transactionRepository(Ref ref) =>
    _unbound('transactionRepository');

@Riverpod(keepAlive: true)
CategoryRepository categoryRepository(Ref ref) =>
    _unbound('categoryRepository');

@Riverpod(keepAlive: true)
IncomeSourceRepository incomeSourceRepository(Ref ref) =>
    _unbound('incomeSourceRepository');

@Riverpod(keepAlive: true)
RecurringItemRepository recurringItemRepository(Ref ref) =>
    _unbound('recurringItemRepository');

@Riverpod(keepAlive: true)
SettingsRepository settingsRepository(Ref ref) =>
    _unbound('settingsRepository');

@Riverpod(keepAlive: true)
BackupRepository backupRepository(Ref ref) => _unbound('backupRepository');
