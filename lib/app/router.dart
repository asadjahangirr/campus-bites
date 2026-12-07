import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/cafe_catalog.dart';
import '../data/demo_session.dart';
import '../presentation/screens/cafe_form_screen.dart';
import '../data/sample_data.dart';
import '../presentation/screens/cart_screen.dart';
import '../presentation/screens/checkout_screen.dart';
import '../presentation/screens/edit_profile_screen.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/item_screen.dart';
import '../presentation/screens/login_screen.dart';
import '../presentation/screens/menu_screen.dart';
import '../presentation/screens/order_confirmation_screen.dart';
import '../presentation/screens/order_status_screen.dart';
import '../presentation/screens/orders_screen.dart';
import '../presentation/screens/profile_screen.dart';
import '../presentation/screens/search_screen.dart';
import '../presentation/screens/sign_up_screen.dart';
import '../presentation/screens/unavailable_screen.dart';
import '../presentation/screens/welcome_screen.dart';
import '../presentation/widgets/screen_body.dart';
import '../presentation/widgets/cafe_catalog_status.dart';

enum AppRoute {
  welcome,
  login,
  signUp,
  home,
  search,
  menu,
  addCafe,
  editCafe,
  item,
  cart,
  checkout,
  confirmation,
  orderStatus,
  orders,
  profile,
  editProfile,
}

const _tabs = [AppRoute.home, AppRoute.orders, AppRoute.cart, AppRoute.profile];

void goToTab(BuildContext context, int index) =>
    context.goNamed(_tabs[index].name);

GoRouter createRouter(DemoSession session) => GoRouter(
  initialLocation: '/',
  errorBuilder: (_, _) => const UnavailableScreen(),
  routes: [
    GoRoute(
      path: '/',
      name: AppRoute.welcome.name,
      builder: (_, _) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/login',
      name: AppRoute.login.name,
      builder: (_, _) => const LoginScreen(),
    ),
    GoRoute(
      path: '/sign-up',
      name: AppRoute.signUp.name,
      builder: (_, _) => const SignUpScreen(),
    ),
    GoRoute(
      path: '/home',
      name: AppRoute.home.name,
      builder: (_, _) => const HomeScreen(),
    ),
    GoRoute(
      path: '/search',
      name: AppRoute.search.name,
      builder: (_, _) => const SearchScreen(),
    ),
    GoRoute(
      path: '/cafes/new',
      name: AppRoute.addCafe.name,
      builder: (_, _) => const CafeFormScreen(),
    ),
    GoRoute(
      path: '/cafes/:cafeId/edit',
      name: AppRoute.editCafe.name,
      builder: (_, state) =>
          _cafeScreen(state, (cafe) => CafeFormScreen(cafe: cafe)),
    ),
    GoRoute(
      path: '/cafes/:cafeId',
      name: AppRoute.menu.name,
      builder: (_, state) => _cafeScreen(
        state,
        (cafe) => MenuScreen(
          cafe,
          initialQuery: state.uri.queryParameters['q'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: '/cafes/:cafeId/items/:itemId',
      name: AppRoute.item.name,
      builder: (_, state) => _cafeScreen(state, (cafe) {
        final food = menus[cafe.id]
            ?.where((item) => item.id == state.pathParameters['itemId'])
            .firstOrNull;
        return food == null
            ? const UnavailableScreen()
            : ItemScreen(cafe, food);
      }),
    ),
    GoRoute(
      path: '/cart',
      name: AppRoute.cart.name,
      builder: (_, _) => const CartScreen(),
    ),
    GoRoute(
      path: '/checkout',
      name: AppRoute.checkout.name,
      builder: (_, _) => const CheckoutScreen(),
    ),
    GoRoute(
      path: '/orders/:orderId/confirmation',
      name: AppRoute.confirmation.name,
      builder: (_, state) {
        final order = _order(session, state);
        return order == null
            ? const UnavailableScreen()
            : OrderConfirmationScreen(order);
      },
    ),
    GoRoute(
      path: '/orders/:orderId',
      name: AppRoute.orderStatus.name,
      builder: (_, state) {
        final order = _order(session, state);
        return order == null
            ? const UnavailableScreen()
            : OrderStatusScreen(order);
      },
    ),
    GoRoute(
      path: '/orders',
      name: AppRoute.orders.name,
      builder: (_, _) => const OrdersScreen(),
    ),
    GoRoute(
      path: '/profile',
      name: AppRoute.profile.name,
      builder: (_, _) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/profile/edit',
      name: AppRoute.editProfile.name,
      builder: (_, _) => const EditProfileScreen(),
    ),
  ],
);

Widget _cafeScreen(GoRouterState state, Widget Function(Cafe) build) =>
    Consumer(
      builder: (context, ref, _) {
        final id = state.pathParameters['cafeId'];
        if (id == null) return const UnavailableScreen(missingCafe: true);
        return ref
            .watch(cafeProvider(id))
            .when(
              loading: () => Scaffold(
                appBar: AppBar(title: const Text('Café')),
                body: const ScreenBody(children: [CafeCatalogLoading()]),
              ),
              error: (error, _) => Scaffold(
                appBar: AppBar(title: const Text('Café')),
                body: ScreenBody(children: [CafeCatalogError(error)]),
              ),
              data: (cafe) => cafe == null
                  ? const UnavailableScreen(missingCafe: true)
                  : build(cafe),
            );
      },
    );

DemoOrder? _order(DemoSession session, GoRouterState state) {
  final id = int.tryParse(state.pathParameters['orderId'] ?? '');
  return session.orders.where((order) => order.id == id).firstOrNull;
}
