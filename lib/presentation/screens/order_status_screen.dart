import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../../data/demo_session.dart';
import '../../app/theme.dart';
import '../widgets/common_widgets.dart';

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
