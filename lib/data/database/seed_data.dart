/// Categories inserted on first launch. Colors are ARGB ints so the data
/// layer stays free of Flutter UI imports.
class DefaultCategory {
  const DefaultCategory(
    this.name,
    this.iconKey,
    this.colorValue,
    this.essential,
  );

  final String name;
  final String iconKey;
  final int colorValue;
  final bool essential;
}

const defaultCategories = <DefaultCategory>[
  DefaultCategory('Groceries', 'groceries', 0xFF2E7D32, true),
  DefaultCategory('Rent & home', 'home', 0xFF0F766E, true),
  DefaultCategory('Utilities', 'utilities', 0xFF1565C0, true),
  DefaultCategory('Transport', 'transport', 0xFF6A1B9A, true),
  DefaultCategory('Health', 'health', 0xFFC62828, true),
  DefaultCategory('Work supplies', 'work', 0xFF4E342E, true),
  DefaultCategory('Eating out', 'dining', 0xFFEF6C00, false),
  DefaultCategory('Shopping', 'shopping', 0xFFAD1457, false),
  DefaultCategory('Fun', 'fun', 0xFF00838F, false),
  DefaultCategory('Subscriptions', 'subscriptions', 0xFF5D4037, false),
  DefaultCategory('Other', 'other', 0xFF546E7A, false),
];
