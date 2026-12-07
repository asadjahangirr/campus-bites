import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../widgets/screen_body.dart';
import '../../app/spacing.dart';
import '../../app/router.dart';
import '../../data/sample_data.dart';
import '../../data/demo_session.dart';
import '../../data/cafe_catalog.dart';
import '../../app/theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/cafe_catalog_status.dart';
import '../widgets/primary_button.dart';
import '../widgets/summary_line.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final demo = SessionScope.of(context);
    final cafe = demo.cartCafe;
    final listedCafe = cafe == null ? null : ref.watch(cafeProvider(cafe.id));
    final pickupAvailable = listedCafe?.asData?.value?.open == true;
    return Scaffold(
      appBar: AppBar(title: const Text('My cart')),
      body: cafe == null
          ? EmptyMessage(
              icon: Icons.shopping_bag_outlined,
              title: 'Your cart is empty',
              message: 'Browse campus cafés to add something to your cart.',
              actions: [
                FilledButton(
                  onPressed: () => goToTab(context, 0),
                  child: const Text('Browse cafés'),
                ),
              ],
            )
          : ScreenBody(
              children: [
                Text(
                  'My cart',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: Gap.s),
                Text('Pickup from ${cafe.name}'),
                const SizedBox(height: Gap.m),
                for (final item in demo.cart) ...[
                  Panel(
                    padding: const EdgeInsets.all(Gap.s),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              flex: 2,
                              child: FoodPlaceholder(foodId: item.food.id),
                            ),
                            const SizedBox(width: Gap.s),
                            Expanded(
                              flex: 7,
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
                        const SizedBox(height: Gap.s),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              money(item.unitPrice * item.quantity),
                              style: TextStyle(
                                color: context.campusColors.rust,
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
                  const SizedBox(height: Gap.s),
                ],
                if (pickupAvailable)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () => context.pushNamed(
                        AppRoute.menu.name,
                        pathParameters: {'cafeId': cafe.id},
                      ),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Add more items'),
                    ),
                  ),
                if (listedCafe?.isLoading == true) const CafeCatalogLoading(),
                if (listedCafe?.hasError == true)
                  CafeCatalogError(listedCafe!.error!),
                if (listedCafe?.asData != null && !pickupAvailable) ...[
                  const Panel(
                    child: Text(
                      'Pickup is unavailable. Remove these items or choose another café.',
                    ),
                  ),
                  const SizedBox(height: Gap.m),
                ],
                Panel(
                  child: Column(
                    children: [
                      SummaryLine('Subtotal', money(demo.subtotal)),
                      const SizedBox(height: Gap.s),
                      SummaryLine('Service fee', money(DemoSession.serviceFee)),
                      const Divider(height: 22),
                      SummaryLine('Total', money(demo.total), strong: true),
                    ],
                  ),
                ),
              ],
            ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (pickupAvailable)
            BottomAction(
              child: PrimaryButton(
                onPressed: () => context.pushNamed(AppRoute.checkout.name),
                label: 'Proceed to checkout',
              ),
            ),
          const CampusNav(2),
        ],
      ),
    );
  }
}
