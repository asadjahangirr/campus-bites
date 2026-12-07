import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../data/sample_data.dart';
import '../../data/demo_session.dart';
import '../../app/theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/cafe_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final demo = SessionScope.of(context);
    final active = demo.active.firstOrNull;
    final visible = _showAll ? cafes : cafes.take(2);
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Row(
          children: [
            BrandMark(),
            SizedBox(width: 10),
            Flexible(
              child: Text('Campus Bites', overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: const [CartButton(), SizedBox(width: 8)],
      ),
      body: PageBody(
        children: [
          Text('Hi, ${demo.name.split(' ').first}', style: theme.headlineLarge),
          const SizedBox(height: 6),
          const Text('Find your next meal on campus.'),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => context.pushNamed(AppRoute.search.name),
            icon: const Icon(Icons.search_rounded),
            label: const Text('Search food or cafés'),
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
                    onPressed: () => context.pushNamed(
                      AppRoute.orderStatus.name,
                      pathParameters: {'orderId': '${active.id}'},
                    ),
                    child: const Text('Track'),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 22),
          Text('Cafés on campus', style: theme.headlineMedium),
          const SizedBox(height: 12),
          for (final cafe in visible) ...[
            CafeCard(cafe, featured: cafe.id == 'MH'),
            const SizedBox(height: 10),
          ],
          if (cafes.length > 2)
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
