import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../widgets/screen_body.dart';
import '../../app/spacing.dart';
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
    body: ScreenBody(
      children: [
        const SizedBox(height: Gap.m),
        CircleAvatar(
          radius: 42,
          backgroundColor: context.campusColors.sage,
          foregroundColor: context.campusColors.olive,
          child: const Icon(Icons.check_rounded, size: 48),
        ),
        const SizedBox(height: Gap.m),
        Text(
          'Order placed!',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: Gap.s),
        Center(child: Tag('Order #${order.id}')),
        const SizedBox(height: Gap.l),
        Panel(
          child: Column(
            children: [
              SummaryLine('Pickup from', order.cafe.name),
              const SizedBox(height: Gap.s),
              SummaryLine('Pickup time', order.pickup),
              const SizedBox(height: Gap.s),
              SummaryLine('Payment', order.payment),
              const Divider(height: 22),
              SummaryLine('Total', money(order.total), strong: true),
            ],
          ),
        ),
        const SizedBox(height: Gap.s),
        const Center(
          child: Text(
            'Check order status before heading to the café.',
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: Gap.m),
        PrimaryButton(
          label: 'Track order',
          onPressed: () => context.pushReplacementNamed(
            AppRoute.orderStatus.name,
            pathParameters: {'orderId': '${order.id}'},
          ),
        ),
        const SizedBox(height: Gap.s),
        OutlinedButton.icon(
          onPressed: () => goToTab(context, 0),
          icon: const Icon(Icons.home_outlined),
          label: const Text('Back to home'),
        ),
      ],
    ),
  );
}
