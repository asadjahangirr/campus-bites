import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../data/sample_data.dart';
import '../../data/demo_session.dart';
import '../../app/theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/primary_button.dart';
import '../widgets/summary_line.dart';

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
    context.pushReplacementNamed(
      AppRoute.confirmation.name,
      pathParameters: {'orderId': '${order.id}'},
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
                const Icon(Icons.storefront_outlined, color: olive),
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
            SummaryLine('${demo.count} items', money(demo.total), strong: true),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                label: 'Place demo order',
                onPressed: () => _placeOrder(demo, pickup),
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
