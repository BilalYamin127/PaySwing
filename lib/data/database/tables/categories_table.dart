import 'package:drift/drift.dart';

/// Expense categories. [isEssential] drives Bad month mode: non-essential
/// categories and bills are the ones suggested for trimming.
@DataClassName('CategoryRow')
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 40)();

  /// Key into the app's icon map (see core/constants/category_icons.dart).
  TextColumn get iconKey => text().withDefault(const Constant('other'))();
  IntColumn get colorValue => integer()();
  BoolColumn get isEssential => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
}
