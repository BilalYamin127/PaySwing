// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(settingsStream)
final settingsStreamProvider = SettingsStreamProvider._();

final class SettingsStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<AppSettings>,
          AppSettings,
          Stream<AppSettings>
        >
    with $FutureModifier<AppSettings>, $StreamProvider<AppSettings> {
  SettingsStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsStreamProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsStreamHash();

  @$internal
  @override
  $StreamProviderElement<AppSettings> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<AppSettings> create(Ref ref) {
    return settingsStream(ref);
  }
}

String _$settingsStreamHash() => r'9e1fe07f7956bb538d258576139962e8e9207b79';

/// All categories, archived included (history still needs their names).

@ProviderFor(categoriesStream)
final categoriesStreamProvider = CategoriesStreamProvider._();

/// All categories, archived included (history still needs their names).

final class CategoriesStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Category>>,
          List<Category>,
          Stream<List<Category>>
        >
    with $FutureModifier<List<Category>>, $StreamProvider<List<Category>> {
  /// All categories, archived included (history still needs their names).
  CategoriesStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoriesStreamProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoriesStreamHash();

  @$internal
  @override
  $StreamProviderElement<List<Category>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Category>> create(Ref ref) {
    return categoriesStream(ref);
  }
}

String _$categoriesStreamHash() => r'27ed6635ff57f1ff3cb2df75ecfb73885d4ea2d9';

@ProviderFor(billsStream)
final billsStreamProvider = BillsStreamProvider._();

final class BillsStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<RecurringItem>>,
          List<RecurringItem>,
          Stream<List<RecurringItem>>
        >
    with
        $FutureModifier<List<RecurringItem>>,
        $StreamProvider<List<RecurringItem>> {
  BillsStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billsStreamProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billsStreamHash();

  @$internal
  @override
  $StreamProviderElement<List<RecurringItem>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<RecurringItem>> create(Ref ref) {
    return billsStream(ref);
  }
}

String _$billsStreamHash() => r'0e9c92440c4fd0d1318f26dc208e56be503d8e0f';

@ProviderFor(incomeSourcesStream)
final incomeSourcesStreamProvider = IncomeSourcesStreamProvider._();

final class IncomeSourcesStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<IncomeSource>>,
          List<IncomeSource>,
          Stream<List<IncomeSource>>
        >
    with
        $FutureModifier<List<IncomeSource>>,
        $StreamProvider<List<IncomeSource>> {
  IncomeSourcesStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'incomeSourcesStreamProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$incomeSourcesStreamHash();

  @$internal
  @override
  $StreamProviderElement<List<IncomeSource>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<IncomeSource>> create(Ref ref) {
    return incomeSourcesStream(ref);
  }
}

String _$incomeSourcesStreamHash() =>
    r'74fb5e1ea2cd2e0387ce55f7fcc2efbbc7175c45';

/// Income minus expenses over all time (without the starting balance).

@ProviderFor(netTotalStream)
final netTotalStreamProvider = NetTotalStreamProvider._();

/// Income minus expenses over all time (without the starting balance).

final class NetTotalStreamProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  /// Income minus expenses over all time (without the starting balance).
  NetTotalStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netTotalStreamProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netTotalStreamHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return netTotalStream(ref);
  }
}

String _$netTotalStreamHash() => r'f1d17282ee0fc024e6df3002538fe106c2941d73';

/// Income of each of the last complete months, oldest first.

@ProviderFor(recentMonthlyIncome)
final recentMonthlyIncomeProvider = RecentMonthlyIncomeProvider._();

/// Income of each of the last complete months, oldest first.

final class RecentMonthlyIncomeProvider
    extends
        $FunctionalProvider<AsyncValue<List<int>>, List<int>, Stream<List<int>>>
    with $FutureModifier<List<int>>, $StreamProvider<List<int>> {
  /// Income of each of the last complete months, oldest first.
  RecentMonthlyIncomeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentMonthlyIncomeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentMonthlyIncomeHash();

  @$internal
  @override
  $StreamProviderElement<List<int>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<int>> create(Ref ref) {
    return recentMonthlyIncome(ref);
  }
}

String _$recentMonthlyIncomeHash() =>
    r'26565b48ddabd9e7a9da0289bdd5af9aacc1f4b3';

/// Transactions with `start <= date < end`, newest first.

@ProviderFor(transactionsInRange)
final transactionsInRangeProvider = TransactionsInRangeFamily._();

/// Transactions with `start <= date < end`, newest first.

final class TransactionsInRangeProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TransactionEntry>>,
          List<TransactionEntry>,
          Stream<List<TransactionEntry>>
        >
    with
        $FutureModifier<List<TransactionEntry>>,
        $StreamProvider<List<TransactionEntry>> {
  /// Transactions with `start <= date < end`, newest first.
  TransactionsInRangeProvider._({
    required TransactionsInRangeFamily super.from,
    required (DateTime, DateTime) super.argument,
  }) : super(
         retry: null,
         name: r'transactionsInRangeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$transactionsInRangeHash();

  @override
  String toString() {
    return r'transactionsInRangeProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<TransactionEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<TransactionEntry>> create(Ref ref) {
    final argument = this.argument as (DateTime, DateTime);
    return transactionsInRange(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is TransactionsInRangeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$transactionsInRangeHash() =>
    r'e0ebc0f4fde619ab1d14f688be9676d4bd230a43';

/// Transactions with `start <= date < end`, newest first.

final class TransactionsInRangeFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<List<TransactionEntry>>,
          (DateTime, DateTime)
        > {
  TransactionsInRangeFamily._()
    : super(
        retry: null,
        name: r'transactionsInRangeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Transactions with `start <= date < end`, newest first.

  TransactionsInRangeProvider call(DateTime start, DateTime end) =>
      TransactionsInRangeProvider._(argument: (start, end), from: this);

  @override
  String toString() => r'transactionsInRangeProvider';
}

@ProviderFor(recentTransactions)
final recentTransactionsProvider = RecentTransactionsFamily._();

final class RecentTransactionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TransactionEntry>>,
          List<TransactionEntry>,
          Stream<List<TransactionEntry>>
        >
    with
        $FutureModifier<List<TransactionEntry>>,
        $StreamProvider<List<TransactionEntry>> {
  RecentTransactionsProvider._({
    required RecentTransactionsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'recentTransactionsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recentTransactionsHash();

  @override
  String toString() {
    return r'recentTransactionsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<TransactionEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<TransactionEntry>> create(Ref ref) {
    final argument = this.argument as int;
    return recentTransactions(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RecentTransactionsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recentTransactionsHash() =>
    r'9c6ae0de5c610bda11a42437d61a51ef6d5ad67b';

final class RecentTransactionsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<TransactionEntry>>, int> {
  RecentTransactionsFamily._()
    : super(
        retry: null,
        name: r'recentTransactionsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RecentTransactionsProvider call(int limit) =>
      RecentTransactionsProvider._(argument: limit, from: this);

  @override
  String toString() => r'recentTransactionsProvider';
}

@ProviderFor(monthlyTotalsInRange)
final monthlyTotalsInRangeProvider = MonthlyTotalsInRangeFamily._();

final class MonthlyTotalsInRangeProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MonthTotal>>,
          List<MonthTotal>,
          Stream<List<MonthTotal>>
        >
    with $FutureModifier<List<MonthTotal>>, $StreamProvider<List<MonthTotal>> {
  MonthlyTotalsInRangeProvider._({
    required MonthlyTotalsInRangeFamily super.from,
    required (DateTime, DateTime) super.argument,
  }) : super(
         retry: null,
         name: r'monthlyTotalsInRangeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$monthlyTotalsInRangeHash();

  @override
  String toString() {
    return r'monthlyTotalsInRangeProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<MonthTotal>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<MonthTotal>> create(Ref ref) {
    final argument = this.argument as (DateTime, DateTime);
    return monthlyTotalsInRange(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is MonthlyTotalsInRangeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$monthlyTotalsInRangeHash() =>
    r'213b613c4c4b8738331c40e71301632425e3e2b0';

final class MonthlyTotalsInRangeFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<List<MonthTotal>>,
          (DateTime, DateTime)
        > {
  MonthlyTotalsInRangeFamily._()
    : super(
        retry: null,
        name: r'monthlyTotalsInRangeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MonthlyTotalsInRangeProvider call(DateTime start, DateTime end) =>
      MonthlyTotalsInRangeProvider._(argument: (start, end), from: this);

  @override
  String toString() => r'monthlyTotalsInRangeProvider';
}

@ProviderFor(expensesByCategoryInRange)
final expensesByCategoryInRangeProvider = ExpensesByCategoryInRangeFamily._();

final class ExpensesByCategoryInRangeProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CategoryTotal>>,
          List<CategoryTotal>,
          Stream<List<CategoryTotal>>
        >
    with
        $FutureModifier<List<CategoryTotal>>,
        $StreamProvider<List<CategoryTotal>> {
  ExpensesByCategoryInRangeProvider._({
    required ExpensesByCategoryInRangeFamily super.from,
    required (DateTime, DateTime) super.argument,
  }) : super(
         retry: null,
         name: r'expensesByCategoryInRangeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$expensesByCategoryInRangeHash();

  @override
  String toString() {
    return r'expensesByCategoryInRangeProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<CategoryTotal>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CategoryTotal>> create(Ref ref) {
    final argument = this.argument as (DateTime, DateTime);
    return expensesByCategoryInRange(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is ExpensesByCategoryInRangeProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$expensesByCategoryInRangeHash() =>
    r'e1e90bcd7fe9f36c964699a615efaeb2b08544db';

final class ExpensesByCategoryInRangeFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<List<CategoryTotal>>,
          (DateTime, DateTime)
        > {
  ExpensesByCategoryInRangeFamily._()
    : super(
        retry: null,
        name: r'expensesByCategoryInRangeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ExpensesByCategoryInRangeProvider call(DateTime start, DateTime end) =>
      ExpensesByCategoryInRangeProvider._(argument: (start, end), from: this);

  @override
  String toString() => r'expensesByCategoryInRangeProvider';
}
