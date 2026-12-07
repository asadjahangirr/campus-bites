import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../data/sample_data.dart';
import '../../data/demo_session.dart';
import '../../app/theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/primary_button.dart';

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
    context.pushNamed(AppRoute.cart.name);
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
          FoodPlaceholder(foodId: food.id, hero: true),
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
            child: PrimaryButton(
              onPressed: _add,
              label: 'Add to cart · ${money(price * _quantity)}',
            ),
          ),
          const CampusNav(0),
        ],
      ),
    );
  }
}
