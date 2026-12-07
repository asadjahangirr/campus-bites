import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/demo_session.dart';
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

enum AppRoute {
  welcome,
  login,
  signUp,
  home,
  search,
  menu,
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
      path: '/cafes/:cafeId',
      name: AppRoute.menu.name,
      builder: (_, state) {
        final cafe = _cafe(state);
        return cafe == null
            ? const UnavailableScreen()
            : MenuScreen(
                cafe,
                initialQuery: state.uri.queryParameters['q'] ?? '',
              );
      },
    ),
    GoRoute(
      path: '/cafes/:cafeId/items/:itemId',
      name: AppRoute.item.name,
      builder: (_, state) {
        final cafe = _cafe(state);
        if (cafe == null) return const UnavailableScreen();
        final food = menus[cafe.id]
            ?.where((item) => item.id == state.pathParameters['itemId'])
            .firstOrNull;
        return food == null
            ? const UnavailableScreen()
            : ItemScreen(cafe, food);
      },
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

Cafe? _cafe(GoRouterState state) => cafes
    .where((cafe) => cafe.id == state.pathParameters['cafeId'])
    .firstOrNull;

DemoOrder? _order(DemoSession session, GoRouterState state) {
  final id = int.tryParse(state.pathParameters['orderId'] ?? '');
  return session.orders.where((order) => order.id == id).firstOrNull;
}
