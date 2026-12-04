import 'package:material_ui/material_ui.dart';

/// Maps stored icon keys to Material icons. Keys are persisted, so only add.
const categoryIcons = <String, IconData>{
  'groceries': Icons.local_grocery_store_outlined,
  'home': Icons.home_outlined,
  'utilities': Icons.bolt_outlined,
  'transport': Icons.directions_bus_outlined,
  'health': Icons.favorite_outline,
  'work': Icons.work_outline,
  'dining': Icons.restaurant_outlined,
  'shopping': Icons.shopping_bag_outlined,
  'fun': Icons.celebration_outlined,
  'subscriptions': Icons.subscriptions_outlined,
  'education': Icons.school_outlined,
  'family': Icons.family_restroom_outlined,
  'phone': Icons.phone_android_outlined,
  'other': Icons.category_outlined,
};

IconData iconForKey(String key) =>
    categoryIcons[key] ?? Icons.category_outlined;
