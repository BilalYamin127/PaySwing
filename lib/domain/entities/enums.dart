/// Shared enums used by entities and persisted by the data layer by name.
/// Never rename a value without a database migration: names are stored.
library;

enum TransactionType { income, expense }

/// How often a bill repeats.
/// [dueDay] meaning per value: weekly = ISO weekday 1-7,
/// monthly = day of month 1-31 (clamped to month length),
/// yearly = day of month together with a due month.
enum BillFrequency { weekly, monthly, yearly }

/// How often an income source usually pays.
enum IncomeFrequency { weekly, biweekly, monthly, irregular }

enum AppThemeMode { system, light, dark }
