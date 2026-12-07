import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../widgets/screen_body.dart';
import '../../app/spacing.dart';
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
    final replace = current != null && current.id != widget.cafe.id;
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
      body: ScreenBody(
        children: [
          FoodPlaceholder(foodId: food.id, hero: true),
          const SizedBox(height: Gap.m),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  food.name,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(width: Gap.s),
              Tag(
                money(price),
                background: context.campusColors.clay,
                foreground: context.campusColors.rust,
              ),
            ],
          ),
          const SizedBox(height: Gap.s),
          Text(food.description),
          const SizedBox(height: Gap.l),
          const FieldLabel('Size'),
          Wrap(
            spacing: Gap.s,
            children: [
              for (final size in ['Full', if (food.halfPrice != null) 'Half'])
                ChoiceChip(
                  label: Text(size),
                  selectedColor: context.campusColors.clay,
                  selected: _size == size,
                  onSelected: (_) => setState(() => _size = size),
                ),
            ],
          ),
          const SizedBox(height: Gap.m),
          const FieldLabel('Special note'),
          TextField(
            controller: _note,
            minLines: 2,
            maxLines: 3,
            decoration: const InputDecoration(hintText: 'e.g. less spicy'),
          ),
          const SizedBox(height: Gap.m),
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
