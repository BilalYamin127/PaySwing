import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/feedback.dart';
import '../../../core/widgets/input_dialogs.dart';
import '../../../core/widgets/state_views.dart';
import '../../../domain/entities/category.dart';
import '../viewmodel/categories_view_model.dart';

class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesViewModelProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _add(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Add category'),
      ),
      body: AsyncValueView(
        value: categories,
        onRetry: () => ref.invalidate(categoriesViewModelProvider),
        isEmpty: (c) => c.isEmpty,
        empty: const EmptyView(
          icon: Icons.category_outlined,
          title: 'No categories',
          message: 'Add a category to sort your spending.',
        ),
        data: (list) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
          children: [
            Text(
              'Switch off "Essential" for spending you could cut in a bad month.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [for (final c in list) _CategoryTile(category: c)],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final name = await _askName(context, title: 'New category');
    if (name == null || !context.mounted) return;
    final error = await ref
        .read(categoriesViewModelProvider.notifier)
        .add(name, essential: false);
    if (context.mounted) reportResult(context, error);
  }
}

class _CategoryTile extends ConsumerWidget {
  const _CategoryTile({required this.category});

  final Category category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(categoriesViewModelProvider.notifier);
    return ListTile(
      leading: CategoryAvatar(category: category),
      title: Text(category.name),
      subtitle: Text(category.isEssential ? 'Essential' : 'Non-essential'),
      onTap: () async {
        final name = await _askName(
          context,
          title: 'Rename',
          initial: category.name,
        );
        if (name == null) return;
        final error = await vm.rename(category, name);
        if (context.mounted) reportResult(context, error);
      },
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Switch(
            value: category.isEssential,
            onChanged: (v) async {
              final error = await vm.setEssential(category, v);
              if (context.mounted) reportResult(context, error);
            },
          ),
          IconButton(
            tooltip: 'Hide ${category.name}',
            icon: const Icon(Icons.archive_outlined),
            onPressed: () async {
              final ok = await confirm(
                context,
                title: 'Hide ${category.name}?',
                message: 'It disappears from pickers. Past spending keeps it.',
                confirmLabel: 'Hide',
              );
              if (!ok) return;
              final error = await vm.archive(category);
              if (context.mounted) reportResult(context, error);
            },
          ),
        ],
      ),
    );
  }
}

Future<String?> _askName(
  BuildContext context, {
  required String title,
  String? initial,
}) => showTextDialog(context, title: title, label: 'Name', initial: initial);
