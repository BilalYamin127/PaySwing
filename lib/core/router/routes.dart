abstract final class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const bills = '/bills';
  static const income = '/income';
  static const insights = '/insights';
  static const settings = '/settings';
  static const categories = '/settings/categories';

  /// Quick add. Query: `type=income` to start on income, `id=<n>` to edit.
  static const add = '/add';

  static String addIncome() => '$add?type=income';
  static String edit(int id) => '$add?id=$id';
}
