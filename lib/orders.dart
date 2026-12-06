import 'package:material_ui/material_ui.dart';

import 'catalog.dart';
import 'demo.dart';
import 'design.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final demo = SessionScope.of(context);
    final cafe = demo.cartCafe;
    return Scaffold(
      appBar: AppBar(title: const Text('My cart')),
      body: cafe == null
          ? EmptyMessage(
              icon: Icons.shopping_bag_outlined,
              title: 'Your cart is empty',
              message: 'Browse campus cafés to add something to your cart.',
              actions: [
                FilledButton(
                  onPressed: () => openTab(context, 0),
                  child: const Text('Browse cafés'),
                ),
              ],
            )
          : PageBody(
              children: [
                Text(
                  'My cart',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 7),
                Text('Pickup from ${cafe.name}'),
                const SizedBox(height: 16),
                for (final item in demo.cart) ...[
                  Panel(
                    padding: const EdgeInsets.all(11),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FoodPhoto(
                              item.food.image,
                              width: 58,
                              height: 58,
                              radius: 10,
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.food.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium,
                                  ),
                                  Text(item.size),
                                  if (item.note.isNotEmpty) Text(item.note),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Remove ${item.food.name}',
                              onPressed: () => demo.setQuantity(item, 0),
                              icon: const Icon(Icons.close_rounded, size: 19),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              money(item.unitPrice * item.quantity),
                              style: const TextStyle(
                                color: rust,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            QuantityControl(
                              quantity: item.quantity,
                              onMinus: () =>
                                  demo.setQuantity(item, item.quantity - 1),
                              onPlus: () =>
                                  demo.setQuantity(item, item.quantity + 1),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 9),
                ],
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => openPage(context, MenuScreen(cafe)),
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Add more items'),
                  ),
                ),
                Panel(
                  child: Column(
                    children: [
                      _SummaryLine('Subtotal', money(demo.subtotal)),
                      const SizedBox(height: 7),
                      _SummaryLine(
                        'Service fee',
                        money(DemoSession.serviceFee),
                      ),
                      const Divider(height: 22),
                      _SummaryLine('Total', money(demo.total), strong: true),
                    ],
                  ),
                ),
              ],
            ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (cafe != null)
            BottomAction(
              child: FilledButton(
                onPressed: () => openPage(context, const CheckoutScreen()),
                child: const Text('Proceed to checkout'),
              ),
            ),
          const CampusNav(2),
        ],
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine(this.label, this.value, {this.strong = false});
  final String label;
  final String value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final style = strong ? Theme.of(context).textTheme.titleMedium : null;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(label, style: style)),
        const SizedBox(width: 12),
        Flexible(
          child: Text(value, textAlign: TextAlign.right, style: style),
        ),
      ],
    );
  }
}

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  static const _payments = ['Cash on pickup', 'Card', 'Online wallet'];
  int _payment = 0;
  TimeOfDay? _scheduled;

  Future<void> _chooseTime() async {
    final choice = await showTimePicker(
      context: context,
      initialTime: _scheduled ?? const TimeOfDay(hour: 12, minute: 30),
    );
    if (choice != null && mounted) setState(() => _scheduled = choice);
  }

  void _placeOrder(DemoSession demo, String pickup) {
    final order = demo.placeOrder(pickup, _payments[_payment]);
    if (order == null) return;
    Navigator.of(context).pushReplacement<void, void>(
      MaterialPageRoute(builder: (_) => OrderConfirmationScreen(order)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final demo = SessionScope.of(context);
    final cafe = demo.cartCafe;
    if (cafe == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: const EmptyMessage(
          icon: Icons.shopping_bag_outlined,
          title: 'Your cart is empty',
          message: 'Add items before checking out.',
        ),
      );
    }
    final pickup =
        _scheduled?.format(context) ?? 'In about ${cafe.minutes} min';
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: PageBody(
        children: [
          const FieldLabel('Pickup from'),
          Panel(
            child: Row(
              children: [
                FoodPhoto(cafe.image, width: 52, height: 52),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cafe.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(cafe.location),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const FieldLabel('Pickup time'),
          Panel(
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                _Option(
                  label: 'As soon as possible',
                  subtitle: 'About ${cafe.minutes} min',
                  selected: _scheduled == null,
                  onTap: () => setState(() => _scheduled = null),
                ),
                _Option(
                  label: 'Choose a time',
                  subtitle:
                      _scheduled?.format(context) ?? 'Schedule your pickup',
                  selected: _scheduled != null,
                  onTap: _chooseTime,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const FieldLabel('Payment'),
          Panel(
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                for (var index = 0; index < _payments.length; index++)
                  _Option(
                    label: _payments[index],
                    selected: _payment == index,
                    subtitle: [
                      'Pay at the café',
                      'Demo payment',
                      'Easypaisa or similar',
                    ][index],
                    onTap: () => setState(() => _payment = index),
                  ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAction(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SummaryLine(
              '${demo.count} items',
              money(demo.total),
              strong: true,
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => _placeOrder(demo, pickup),
                child: const Text('Place demo order'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.label,
    required this.selected,
    required this.onTap,
    this.subtitle,
  });
  final String label;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    dense: true,
    selected: selected,
    onTap: onTap,
    leading: Icon(
      selected ? Icons.radio_button_checked : Icons.radio_button_off,
      color: selected ? rust : muted,
    ),
    title: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
    subtitle: subtitle == null ? null : Text(subtitle!),
  );
}

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen(this.order, {super.key});
  final DemoOrder order;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        tooltip: 'Close confirmation',
        onPressed: () => openTab(context, 0),
        icon: const Icon(Icons.close_rounded),
      ),
    ),
    body: PageBody(
      children: [
        const SizedBox(height: 16),
        const CircleAvatar(
          radius: 42,
          backgroundColor: sage,
          foregroundColor: olive,
          child: Icon(Icons.check_rounded, size: 48),
        ),
        const SizedBox(height: 16),
        Text(
          'Order placed!',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 11),
        Center(child: Tag('Order #${order.id}')),
        const SizedBox(height: 22),
        Panel(
          child: Column(
            children: [
              _SummaryLine('Pickup from', order.cafe.name),
              const SizedBox(height: 8),
              _SummaryLine('Pickup time', order.pickup),
              const SizedBox(height: 8),
              _SummaryLine('Payment', order.payment),
              const Divider(height: 22),
              _SummaryLine('Total', money(order.total), strong: true),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            'Check order status before heading to the café.',
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 19),
        FilledButton(
          onPressed: () {
            SessionScope.of(context).selectTab(1);
            Navigator.of(context).pushReplacement<void, void>(
              MaterialPageRoute(builder: (_) => OrderStatusScreen(order)),
            );
          },
          child: const Text('Track order'),
        ),
        const SizedBox(height: 7),
        OutlinedButton.icon(
          onPressed: () => openTab(context, 0),
          icon: const Icon(Icons.home_outlined),
          label: const Text('Back to home'),
        ),
      ],
    ),
  );
}

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final demo = SessionScope.of(context);
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('My orders')),
      body: PageBody(
        children: [
          Text('Active orders', style: theme.headlineMedium),
          const SizedBox(height: 11),
          if (demo.active.isEmpty)
            const Panel(child: Text('No active orders.')),
          for (final order in demo.active) ...[
            _OrderCard(order),
            const SizedBox(height: 9),
          ],
          const SizedBox(height: 16),
          Text('Past orders', style: theme.headlineMedium),
          const SizedBox(height: 11),
          for (final order in demo.past) ...[
            _OrderCard(order),
            const SizedBox(height: 9),
          ],
        ],
      ),
      bottomNavigationBar: const CampusNav(1),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard(this.order);
  final DemoOrder order;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    elevation: 0,
    color: paper,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: lineColor),
    ),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
      onTap: () => openPage(context, OrderStatusScreen(order)),
      title: Text(
        'Order #${order.id}',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Text('${order.cafe.name}\n${order.dateLabel}'),
      trailing: Tag(
        order.stage.label,
        background: order.stage == OrderStage.cancelled ? clay : sage,
        foreground: order.stage == OrderStage.cancelled ? rust : olive,
      ),
    ),
  );
}

class OrderStatusScreen extends StatelessWidget {
  const OrderStatusScreen(this.order, {super.key});
  final DemoOrder order;

  @override
  Widget build(BuildContext context) {
    final current = order.stage;
    final demo = SessionScope.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Order #${order.id}'),
        actions: [
          IconButton(
            tooltip: demo.notifications
                ? 'Turn order notifications off'
                : 'Turn order notifications on',
            onPressed: () => demo.setNotifications(!demo.notifications),
            icon: Icon(
              demo.notifications
                  ? Icons.notifications_outlined
                  : Icons.notifications_off_outlined,
            ),
          ),
        ],
      ),
      body: PageBody(
        children: [
          Panel(
            color: sage,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.cafe.name,
                  style: const TextStyle(
                    color: olive,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  switch (current) {
                    OrderStage.preparing => 'Ready in 10 minutes',
                    OrderStage.placed => 'Pickup ${order.pickup.toLowerCase()}',
                    _ => current.label,
                  },
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(color: olive),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (current != OrderStage.cancelled)
            Panel(
              child: Column(
                children: [
                  for (final stage in OrderStage.values.take(
                    OrderStage.cancelled.index,
                  ))
                    _TimelineStep(
                      stage: stage,
                      current: current,
                      date: order.dateLabel,
                    ),
                ],
              ),
            )
          else
            const Panel(child: Text('This order was cancelled.')),
          const SizedBox(height: 10),
          if (current != OrderStage.cancelled)
            OutlinedButton.icon(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Pickup QR'),
                  content: const Text(
                    'QR scanning will be available once café pickup is connected.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              ),
              icon: const Icon(Icons.qr_code_scanner_rounded),
              label: const Text('Scan pickup QR'),
            ),
        ],
      ),
      bottomNavigationBar: const CampusNav(1),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.stage,
    required this.current,
    required this.date,
  });
  final OrderStage stage;
  final OrderStage current;
  final String date;

  @override
  Widget build(BuildContext context) {
    final done = stage.index < current.index || current == OrderStage.completed;
    final active = stage == current && !done;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 29,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: done ? olive : (active ? rust : oat),
                  foregroundColor: done || active ? cream : muted,
                  child: Icon(
                    done
                        ? Icons.check_rounded
                        : (active ? Icons.circle : Icons.circle_outlined),
                    size: active ? 9 : 15,
                  ),
                ),
                if (stage != OrderStage.completed)
                  Expanded(
                    child: Container(width: 2, color: done ? olive : lineColor),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: stage == OrderStage.completed ? 0 : 14,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stage.label,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(switch (stage) {
                    OrderStage.placed => date,
                    OrderStage.preparing => 'The café is making your order',
                    OrderStage.ready => 'Collect your order at the counter',
                    OrderStage.pickedUp => 'Pickup confirmed by the café',
                    _ => 'Order finished',
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
