import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../data/sample_data.dart';
import '../../data/demo_session.dart';
import '../../app/theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/primary_button.dart';

enum _MenuState {
  normal('Normal'),
  loading('Loading'),
  empty('Empty'),
  error('Error');

  const _MenuState(this.label);
  final String label;
}

class MenuScreen extends StatefulWidget {
  const MenuScreen(this.cafe, {super.key, this.initialQuery = ''});
  final Cafe cafe;
  final String initialQuery;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  late final _search = TextEditingController(text: widget.initialQuery);
  String _category = 'All';
  bool _showMore = false;
  late _MenuState _state = widget.cafe.open
      ? _MenuState.normal
      : _MenuState.empty;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _retry() async {
    setState(() => _state = _MenuState.loading);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted || _state != _MenuState.loading) return;
    setState(
      () => _state = widget.cafe.open ? _MenuState.normal : _MenuState.empty,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cafe = widget.cafe;
    final demo = SessionScope.of(context);
    final menu = menus[cafe.id] ?? const [];
    final query = _search.text.trim().toLowerCase();
    final results = menu
        .where(
          (food) =>
              (_category == 'All' || food.category == _category) &&
              ('${food.name} ${food.description}'.toLowerCase().contains(
                query,
              )),
        )
        .toList();
    final visible = _showMore ? results : results.take(3);
    final Widget body;
    switch (_state) {
      case _MenuState.empty:
        body = EmptyMessage(
          icon: Icons.shopping_basket_outlined,
          title: 'No items right now',
          message: 'The café may be closed or its menu may be unavailable.',
          actions: [
            OutlinedButton(
              onPressed: () => goToTab(context, 0),
              child: const Text('Back to cafés'),
            ),
          ],
        );
      case _MenuState.error:
        body = EmptyMessage(
          icon: Icons.wifi_off_rounded,
          title: 'Couldn’t load the menu',
          message: 'Check your connection and try again.',
          actions: [
            PrimaryButton(label: 'Retry', onPressed: _retry),
            TextButton(
              onPressed: () => goToTab(context, 0),
              child: const Text('Back to cafés'),
            ),
          ],
        );
      case _MenuState.loading:
      case _MenuState.normal:
        body = PageBody(
          children: [
            Text(cafe.name, style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Tag(cafe.open ? 'Open' : 'Closed'),
                Text(
                  cafe.open
                      ? 'Pickup in about ${cafe.minutes} min'
                      : 'Pickup unavailable',
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _search,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'Search this menu',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: 9),
            Wrap(
              spacing: 7,
              children: [
                for (final category in ['All', 'Drinks', 'Snacks', 'Meals'])
                  ChoiceChip(
                    showCheckmark: false,
                    label: Text(category),
                    selectedColor: clay,
                    selected: _category == category,
                    onSelected: (_) => setState(() => _category = category),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            if (_state == _MenuState.loading) ...[
              for (var index = 0; index < 3; index++) ...[
                const _MenuSkeleton(),
                const SizedBox(height: 9),
              ],
              const SizedBox(height: 12),
              const Center(
                child: CircularProgressIndicator(
                  semanticsLabel: 'Loading menu',
                ),
              ),
              const SizedBox(height: 9),
              const Center(child: Text('Loading menu…')),
            ] else ...[
              if (results.isEmpty)
                const Panel(child: Text('No items match your search.')),
              for (final food in visible) ...[
                _FoodCard(cafe, food),
                const SizedBox(height: 9),
              ],
              if (results.length > 3)
                Center(
                  child: TextButton.icon(
                    onPressed: () => setState(() => _showMore = !_showMore),
                    icon: Icon(
                      _showMore ? Icons.expand_less : Icons.expand_more,
                    ),
                    label: Text(
                      _showMore ? 'Show fewer items' : 'View more items',
                    ),
                  ),
                ),
            ],
          ],
        );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Café menu'),
        actions: [
          PopupMenuButton<_MenuState>(
            tooltip: 'Preview menu states',
            onSelected: (state) => setState(() => _state = state),
            itemBuilder: (context) => [
              for (final state in _MenuState.values)
                PopupMenuItem(value: state, child: Text(state.label)),
            ],
          ),
          const CartButton(),
        ],
      ),
      body: body,
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (demo.count > 0 && _state == _MenuState.normal)
            BottomAction(
              child: FilledButton(
                onPressed: () => goToTab(context, 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(child: Text('View cart · ${demo.count} items')),
                    Text(money(demo.subtotal)),
                  ],
                ),
              ),
            ),
          const CampusNav(0),
        ],
      ),
    );
  }
}

class _MenuSkeleton extends StatelessWidget {
  const _MenuSkeleton();

  @override
  Widget build(BuildContext context) => Panel(
    child: Row(
      children: [
        Container(
          width: 55,
          height: 50,
          decoration: BoxDecoration(
            color: oat,
            borderRadius: BorderRadius.circular(9),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 7,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(width: 125, height: 10, color: oat),
              const SizedBox(height: 9),
              Container(width: 82, height: 8, color: oat),
            ],
          ),
        ),
      ],
    ),
  );
}

class _FoodCard extends StatelessWidget {
  const _FoodCard(this.cafe, this.food);
  final Cafe cafe;
  final Food food;

  @override
  Widget build(BuildContext context) {
    void details() => context.pushNamed(
      AppRoute.item.name,
      pathParameters: {'cafeId': cafe.id, 'itemId': food.id},
    );
    return Material(
      color: paper,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: lineColor),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: details,
        child: Padding(
          padding: const EdgeInsets.all(9),
          child: Row(
            children: [
              Flexible(child: FoodPlaceholder(foodId: food.id)),
              const SizedBox(width: 11),
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      food.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      food.description,
                      style: const TextStyle(fontSize: 12),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      money(food.price),
                      style: const TextStyle(
                        color: rust,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Customize ${food.name}',
                onPressed: details,
                style: IconButton.styleFrom(
                  backgroundColor: clay,
                  foregroundColor: rust,
                ),
                icon: const Icon(Icons.add_rounded),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
