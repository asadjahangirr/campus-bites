import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../widgets/screen_body.dart';
import '../../app/spacing.dart';
import '../../app/router.dart';
import '../../data/sample_data.dart';
import '../../data/demo_session.dart';
import '../../app/theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/app_card.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final demo = SessionScope.of(context);
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('My orders')),
      body: ScreenBody(
        children: [
          Text('Active orders', style: theme.headlineMedium),
          const SizedBox(height: Gap.s),
          if (demo.active.isEmpty)
            const Panel(child: Text('No active orders.')),
          for (final order in demo.active) ...[
            _OrderCard(order),
            const SizedBox(height: Gap.s),
          ],
          const SizedBox(height: Gap.m),
          Text('Past orders', style: theme.headlineMedium),
          const SizedBox(height: Gap.s),
          for (final order in demo.past) ...[
            _OrderCard(order),
            const SizedBox(height: Gap.s),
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
  Widget build(BuildContext context) => AppCard(
    title: 'Order #${order.id}',
    subtitle: '${order.cafe.name}\n${order.dateLabel}',
    onTap: () => context.pushNamed(
      AppRoute.orderStatus.name,
      pathParameters: {'orderId': '${order.id}'},
    ),
    trailing: Tag(
      order.stage.label,
      background: order.stage == OrderStage.cancelled
          ? context.campusColors.clay
          : context.campusColors.sage,
      foreground: order.stage == OrderStage.cancelled
          ? context.campusColors.rust
          : context.campusColors.olive,
    ),
  );
}
