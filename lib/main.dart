import 'package:material_ui/material_ui.dart';

import 'auth.dart';
import 'catalog.dart';
import 'demo.dart';
import 'design.dart';
import 'orders.dart';
import 'profile.dart';

void main() => runApp(const CampusBitesApp());

class CampusBitesApp extends StatefulWidget {
  const CampusBitesApp({super.key});

  @override
  State<CampusBitesApp> createState() => _CampusBitesAppState();
}

class _CampusBitesAppState extends State<CampusBitesApp> {
  final _session = DemoSession();
  bool _signedIn = false;

  void _signIn() {
    _session.selectTab(0);
    setState(() => _signedIn = true);
  }

  void _signOut() => setState(() => _signedIn = false);

  @override
  void dispose() {
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SessionScope(
    session: _session,
    child: MaterialApp(
      key: ValueKey(_signedIn),
      title: 'Campus Bites',
      debugShowCheckedModeBanner: false,
      theme: campusTheme(),
      home: _signedIn
          ? _CampusHome(onLogout: _signOut)
          : AuthScreen(onEnter: _signIn),
    ),
  );
}

class _CampusHome extends StatelessWidget {
  const _CampusHome({required this.onLogout});
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) => switch (SessionScope.of(context).tab) {
    1 => const OrdersScreen(),
    2 => const CartScreen(),
    3 => ProfileScreen(onLogout: onLogout),
    _ => const HomeScreen(),
  };
}
