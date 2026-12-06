import 'package:material_ui/material_ui.dart';

import 'demo.dart';
import 'design.dart';
import 'orders.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';
  bool _showAll = false;
  bool _openOnly = false;

  @override
  Widget build(BuildContext context) {
    final demo = SessionScope.of(context);
    final active = demo.active.firstOrNull;
    final query = _query.trim().toLowerCase();
    final results = cafes.where(
      (cafe) =>
          (!_openOnly || cafe.open) &&
          (cafe.name.toLowerCase().contains(query) ||
              (menus[cafe.id] ?? const []).any(
                (food) => food.name.toLowerCase().contains(query),
              )),
    );
    final visible = _showAll || query.isNotEmpty ? results : results.take(2);
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Row(
          children: [BrandMark(), SizedBox(width: 10), Text('Campus Bites')],
        ),
        actions: const [CartButton(), SizedBox(width: 8)],
      ),
      body: PageBody(
        children: [
          Text('Hi, ${demo.name.split(' ').first}', style: theme.headlineLarge),
          const SizedBox(height: 6),
          const Text('Find your next meal on campus.'),
          const SizedBox(height: 16),
          TextField(
            onChanged: (value) => setState(() => _query = value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search food or cafés',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                isSelected: _openOnly,
                tooltip: _openOnly ? 'Show all cafés' : 'Show open cafés only',
                icon: const Icon(Icons.tune_rounded),
                selectedIcon: const Icon(Icons.tune_rounded, color: rust),
                onPressed: () => setState(() => _openOnly = !_openOnly),
              ),
            ),
          ),
          if (active != null) ...[
            const SizedBox(height: 12),
            Panel(
              color: sage,
              padding: const EdgeInsets.fromLTRB(12, 4, 7, 4),
              child: Row(
                children: [
                  const Icon(Icons.schedule_rounded, color: olive, size: 20),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'Order #${active.id} · ${active.stage.label}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: olive,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () =>
                        openPage(context, OrderStatusScreen(active)),
                    child: const Text('Track'),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 22),
          Text(
            query.isEmpty ? 'Cafés on campus' : 'Search results',
            style: theme.headlineMedium,
          ),
          const SizedBox(height: 12),
          if (visible.isEmpty)
            const Panel(child: Text('No cafés match your search.')),
          for (final cafe in visible) ...[
            _CafeCard(
              cafe,
              featured: cafe.id == 'MH' && query.isEmpty,
              query: _query,
            ),
            const SizedBox(height: 10),
          ],
          if (query.isEmpty && results.length > 2)
            Center(
              child: TextButton.icon(
                onPressed: () => setState(() => _showAll = !_showAll),
                icon: Icon(_showAll ? Icons.expand_less : Icons.expand_more),
                label: Text(_showAll ? 'Show fewer cafés' : 'View more cafés'),
              ),
            ),
        ],
      ),
      bottomNavigationBar: const CampusNav(0),
    );
  }
}

class _CafeCard extends StatelessWidget {
  const _CafeCard(this.cafe, {required this.featured, required this.query});
  final Cafe cafe;
  final bool featured;
  final String query;

  @override
  Widget build(BuildContext context) => Material(
    color: paper,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: lineColor),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () => openPage(
        context,
        MenuScreen(
          cafe,
          initialQuery:
              cafe.name.toLowerCase().contains(query.trim().toLowerCase())
              ? ''
              : query,
        ),
      ),
      child: Column(
        children: [
          if (featured) FoodPhoto(cafe.image, height: 118, radius: 0),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 43,
                  height: 43,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: featured ? clay : oat,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    cafe.id,
                    style: const TextStyle(
                      color: rust,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cafe.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(cafe.location, style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
                const SizedBox(width: 5),
                Tag(
                  cafe.open ? 'Open' : 'Closed',
                  background: cafe.open ? sage : oat,
                ),
                const Icon(Icons.chevron_right_rounded, color: muted, size: 17),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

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
              onPressed: () => openTab(context, 0),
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
            FilledButton(onPressed: _retry, child: const Text('Retry')),
            TextButton(
              onPressed: () => openTab(context, 0),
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
                onPressed: () => openTab(context, 2),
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
    void details() => openPage(context, ItemScreen(cafe, food));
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
              FoodPhoto(food.image, width: 70, height: 68, radius: 10),
              const SizedBox(width: 11),
              Expanded(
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

class ItemScreen extends StatefulWidget {
  const ItemScreen(this.cafe, this.food, {super.key});
  final Cafe cafe;
  final Food food;

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  final _note = TextEditingController();
  String _size = 'Full';
  int _quantity = 1;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final demo = SessionScope.of(context);
    final current = demo.cartCafe;
    final replace = current != null && current != widget.cafe;
    if (replace) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Start a new cart?'),
          content: Text(
            'Your cart has items from ${current.name}. Switch to ${widget.cafe.name}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Keep cart'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Switch café'),
            ),
          ],
        ),
      );
      if (!mounted || confirmed != true) return;
    }
    demo.add(
      widget.cafe,
      widget.food,
      _size,
      _note.text.trim(),
      _quantity,
      replaceCart: replace,
    );
    openTab(context, 2);
  }

  @override
  Widget build(BuildContext context) {
    final food = widget.food;
    final price = _size == 'Half' ? food.halfPrice ?? food.price : food.price;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Item details'),
        actions: const [CartButton()],
      ),
      body: PageBody(
        children: [
          FoodPhoto(food.image, height: 185, radius: 20),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  food.name,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(width: 8),
              Tag(money(price), background: clay, foreground: rust),
            ],
          ),
          const SizedBox(height: 5),
          Text(food.description),
          const SizedBox(height: 20),
          const FieldLabel('Size'),
          Wrap(
            spacing: 9,
            children: [
              for (final size in ['Full', if (food.halfPrice != null) 'Half'])
                ChoiceChip(
                  label: Text(size),
                  selectedColor: clay,
                  selected: _size == size,
                  onSelected: (_) => setState(() => _size = size),
                ),
            ],
          ),
          const SizedBox(height: 15),
          const FieldLabel('Special note'),
          TextField(
            controller: _note,
            minLines: 2,
            maxLines: 3,
            decoration: const InputDecoration(hintText: 'e.g. less spicy'),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const FieldLabel('Quantity'),
              QuantityControl(
                quantity: _quantity,
                onMinus: _quantity == 1
                    ? null
                    : () => setState(() => _quantity--),
                onPlus: () => setState(() => _quantity++),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BottomAction(
            child: FilledButton(
              onPressed: _add,
              child: Text('Add to cart · ${money(price * _quantity)}'),
            ),
          ),
          const CampusNav(0),
        ],
      ),
    );
  }
}
