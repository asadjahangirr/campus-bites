import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../data/sample_data.dart';
import '../../app/theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/primary_button.dart';
import '../widgets/summary_line.dart';

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen(this.order, {super.key});
  final DemoOrder order;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        tooltip: 'Close confirmation',
        onPressed: () => goToTab(context, 0),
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
              SummaryLine('Pickup from', order.cafe.name),
              const SizedBox(height: 8),
              SummaryLine('Pickup time', order.pickup),
              const SizedBox(height: 8),
              SummaryLine('Payment', order.payment),
              const Divider(height: 22),
              SummaryLine('Total', money(order.total), strong: true),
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
        PrimaryButton(
          label: 'Track order',
          onPressed: () => context.pushReplacementNamed(
            AppRoute.orderStatus.name,
            pathParameters: {'orderId': '${order.id}'},
          ),
        ),
        const SizedBox(height: 7),
        OutlinedButton.icon(
          onPressed: () => goToTab(context, 0),
          icon: const Icon(Icons.home_outlined),
          label: const Text('Back to home'),
        ),
      ],
    ),
  );
}
