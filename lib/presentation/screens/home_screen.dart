import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/router.dart';
import '../../app/spacing.dart';
import '../../data/cafe.dart';
import '../../data/cafe_catalog.dart';
import '../../data/demo_session.dart';
import '../widgets/cafe_card.dart';
import '../widgets/cafe_catalog_status.dart';
import '../widgets/cafe_delete.dart';
import '../widgets/common_widgets.dart';
import '../widgets/screen_body.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cafes = ref.watch(cafeCatalogProvider);
    final demo = SessionScope.of(context);
    final active = demo.active.firstOrNull;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Row(
          children: [
            BrandMark(),
            SizedBox(width: Gap.s),
            Flexible(
              child: Text('Campus Bites', overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: const [CartButton()],
      ),
      body: ScreenBody(
        maxWidth: 960,
        children: [
          Text(
            'Hi, ${demo.name.split(' ').first}',
            style: theme.textTheme.headlineLarge,
          ),
          const SizedBox(height: Gap.s),
          const Text('Find your next meal on campus.'),
          const SizedBox(height: Gap.m),
          Wrap(
            spacing: Gap.s,
            runSpacing: Gap.s,
            children: [
              OutlinedButton.icon(
                onPressed: () => context.pushNamed(AppRoute.search.name),
                icon: const Icon(Icons.search_rounded),
                label: const Text('Search food or cafés'),
              ),
              FilledButton.icon(
                onPressed: () => context.pushNamed(AppRoute.addCafe.name),
                icon: const Icon(Icons.add),
                label: const Text('Add café'),
              ),
            ],
          ),
          if (active != null) ...[
            const SizedBox(height: Gap.m),
            Panel(
              child: Row(
                children: [
                  const Icon(Icons.schedule_rounded),
                  const SizedBox(width: Gap.s),
                  Expanded(
                    child: Text('Order #${active.id} · ${active.stage.label}'),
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
          const SizedBox(height: Gap.l),
          Text('Cafés on campus', style: theme.textTheme.headlineMedium),
          const SizedBox(height: Gap.m),
          cafes.when(
            loading: () => const CafeCatalogLoading(),
            error: (error, _) => CafeCatalogError(error),
            data: (rows) => rows.isEmpty
                ? const Panel(
                    child: Text('No cafés yet. Tap Add café to add one.'),
                  )
                : _CafeGrid(rows),
          ),
        ],
      ),
      bottomNavigationBar: const CampusNav(0),
    );
  }
}

class _CafeGrid extends ConsumerWidget {
  const _CafeGrid(this.cafes);
  final List<Cafe> cafes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 864
            ? 3
            : constraints.maxWidth >= 544
            ? 2
            : 1;
        final cardWidth =
            (constraints.maxWidth - Gap.m * (columns - 1)) / columns;
        return Wrap(
          spacing: Gap.m,
          runSpacing: Gap.m,
          children: [
            for (final cafe in cafes)
              SizedBox(
                key: ValueKey(cafe.id),
                width: cardWidth,
                child: Dismissible(
                  key: ValueKey('delete-${cafe.id}'),
                  direction: DismissDirection.endToStart,
                  confirmDismiss: (_) async {
                    if (await confirmCafeDeletion(context, cafe) &&
                        context.mounted) {
                      await deleteCafe(
                        ScaffoldMessenger.of(context),
                        ref.read(cafeRepositoryProvider.future),
                        cafe,
                      );
                    }
                    // The repository stream removes the card when the delete is applied.
                    return false;
                  },
                  background: ColoredBox(
                    color: colors.errorContainer,
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Padding(
                        padding: const EdgeInsets.all(Gap.m),
                        child: Icon(
                          Icons.delete_outline,
                          color: colors.onErrorContainer,
                        ),
                      ),
                    ),
                  ),
                  child: CafeCard(cafe),
                ),
              ),
          ],
        );
      },
    );
  }
}
