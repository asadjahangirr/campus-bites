import 'package:material_ui/material_ui.dart';

import '../../app/router.dart';
import '../../data/demo_session.dart';
import '../../app/theme.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 39});
  final double size;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Campus Bites',
    image: true,
    child: ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: rust,
          borderRadius: BorderRadius.circular(size * .29),
        ),
        child: Stack(
          children: [
            Positioned(
              left: size * .15,
              top: size * .13,
              child: Text(
                'C',
                style: TextStyle(
                  color: cream,
                  fontFamily: 'serif',
                  fontSize: size * .62,
                  height: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Positioned(
              left: size * .48,
              top: size * .38,
              child: Text(
                'B',
                style: TextStyle(
                  color: const Color(0xFFFFD4B5),
                  fontFamily: 'serif',
                  fontSize: size * .40,
                  height: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class PageBody extends StatelessWidget {
  const PageBody({
    super.key,
    required this.children,
    this.padding = const EdgeInsets.fromLTRB(20, 12, 20, 24),
  });
  final List<Widget> children;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: ListView(padding: padding, children: children),
      ),
    ),
  );
}

class Panel extends StatelessWidget {
  const Panel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color = paper,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;

  @override
  Widget build(BuildContext context) => Material(
    color: color,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: lineColor),
    ),
    clipBehavior: Clip.antiAlias,
    child: SizedBox(
      width: double.infinity,
      child: Padding(padding: padding, child: child),
    ),
  );
}

class Tag extends StatelessWidget {
  const Tag(
    this.label, {
    super.key,
    this.background = sage,
    this.foreground = olive,
  });
  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(30),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontWeight: FontWeight.w800,
          fontSize: 11,
        ),
      ),
    ),
  );
}

class FoodPlaceholder extends StatelessWidget {
  const FoodPlaceholder({super.key, this.foodId, this.hero = false});
  final String? foodId;
  final bool hero;

  @override
  Widget build(BuildContext context) {
    final icon = switch (foodId) {
      'chai' => Icons.coffee_outlined,
      'naan' || 'roll' => Icons.lunch_dining_outlined,
      'biryani' => Icons.rice_bowl_outlined,
      'bhujia' => Icons.local_dining_outlined,
      _ => Icons.storefront_outlined,
    };
    return AspectRatio(
      aspectRatio: hero ? 2.1 : 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: hero ? sage : oat,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Icon(icon, color: olive, size: hero ? 52 : 26),
        ),
      ),
    );
  }
}

class CampusNav extends StatelessWidget {
  const CampusNav(this.selected, {super.key});
  final int selected;

  @override
  Widget build(BuildContext context) => NavigationBar(
    selectedIndex: selected,
    onDestinationSelected: (index) => goToTab(context, index),
    destinations: const [
      NavigationDestination(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home_rounded),
        label: 'Home',
      ),
      NavigationDestination(
        icon: Icon(Icons.receipt_long_outlined),
        label: 'Orders',
      ),
      NavigationDestination(
        icon: Icon(Icons.shopping_bag_outlined),
        selectedIcon: Icon(Icons.shopping_bag),
        label: 'Cart',
      ),
      NavigationDestination(
        icon: Icon(Icons.person_outline_rounded),
        selectedIcon: Icon(Icons.person_rounded),
        label: 'Profile',
      ),
    ],
  );
}

class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    final count = SessionScope.of(context).count;
    return IconButton(
      tooltip: 'Open cart ($count items)',
      onPressed: () => goToTab(context, 2),
      icon: Badge.count(
        count: count,
        isLabelVisible: count > 0,
        backgroundColor: rust,
        child: const Icon(Icons.shopping_bag_outlined),
      ),
    );
  }
}

class BottomAction extends StatelessWidget {
  const BottomAction({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: paper,
    child: SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    ),
  );
}

class EmptyMessage extends StatelessWidget {
  const EmptyMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actions = const [],
  });
  final IconData icon;
  final String title;
  final String message;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => PageBody(
    children: [
      const SizedBox(height: 52),
      CircleAvatar(
        radius: 35,
        backgroundColor: sage,
        foregroundColor: olive,
        child: Icon(icon, size: 30),
      ),
      const SizedBox(height: 18),
      Text(
        title,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      const SizedBox(height: 8),
      Text(message, textAlign: TextAlign.center),
      if (actions.isNotEmpty) const SizedBox(height: 20),
      Center(
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 6,
          children: actions,
        ),
      ),
    ],
  );
}

class QuantityControl extends StatelessWidget {
  const QuantityControl({
    super.key,
    required this.quantity,
    required this.onMinus,
    required this.onPlus,
  });
  final int quantity;
  final VoidCallback? onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: oat,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'Decrease quantity',
          onPressed: onMinus,
          icon: const Icon(Icons.remove, size: 18),
        ),
        Text('$quantity', style: const TextStyle(fontWeight: FontWeight.w800)),
        IconButton(
          tooltip: 'Increase quantity',
          onPressed: onPlus,
          icon: const Icon(Icons.add, size: 18),
        ),
      ],
    ),
  );
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.label, {super.key});
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 7),
    child: Text(label, style: Theme.of(context).textTheme.titleMedium),
  );
}
