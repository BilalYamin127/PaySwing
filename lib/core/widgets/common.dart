import 'package:material_ui/material_ui.dart';

import '../constants/category_icons.dart';
import '../../domain/entities/category.dart';

/// Title above a group of content.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 24, 4, 8),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

/// Round icon in the category color.
class CategoryAvatar extends StatelessWidget {
  const CategoryAvatar({super.key, this.category, this.icon, this.color});

  final Category? category;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final base =
        color ??
        (category == null ? scheme.outline : Color(category!.colorValue));
    final dark = Theme.of(context).brightness == Brightness.dark;
    return CircleAvatar(
      radius: 20,
      backgroundColor: base.withValues(alpha: dark ? 0.28 : 0.14),
      child: Icon(
        icon ?? iconForKey(category?.iconKey ?? 'other'),
        size: 20,
        color: dark ? Color.lerp(base, Colors.white, 0.45) : base,
      ),
    );
  }
}

/// Card with standard padding.
class PaddedCard extends StatelessWidget {
  const PaddedCard({super.key, required this.child, this.color, this.onTap});

  final Widget child;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
    color: color,
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    ),
  );
}
