import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/data/database/app_database.dart';
import 'package:payswing/data/database/seed_data.dart';
import 'package:payswing/domain/entities/enums.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('creates settings row and default categories', () async {
    final settings = await db.select(db.settings).getSingle();
    expect(settings.currencyCode, 'USD');
    expect(settings.bufferPercent, 20);
    expect(settings.themeMode, AppThemeMode.system);

    final categories = await db.select(db.categories).get();
    expect(categories, hasLength(defaultCategories.length));
    expect(categories.where((c) => c.isEssential), isNotEmpty);
  });

  test('rejects negative amounts', () async {
    expect(
      () => db
          .into(db.transactions)
          .insert(
            TransactionsCompanion.insert(
              type: TransactionType.expense,
              amountMinor: -1,
              date: DateTime(2026),
            ),
          ),
      throwsA(isA<SqliteException>()),
    );
  });

  test('deleting a category keeps its transactions', () async {
    final catId = (await db.select(db.categories).get()).first.id;
    await db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            type: TransactionType.expense,
            amountMinor: 500,
            categoryId: Value(catId),
            date: DateTime(2026),
          ),
        );
    await (db.delete(db.categories)..where((c) => c.id.equals(catId))).go();
    final tx = await db.select(db.transactions).getSingle();
    expect(tx.categoryId, isNull);
  });
}
