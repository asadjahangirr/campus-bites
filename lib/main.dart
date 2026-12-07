import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/router.dart';
import 'app/theme.dart';
import 'data/demo_session.dart';

void main() => runApp(const CampusBitesApp());

class CampusBitesApp extends StatefulWidget {
  const CampusBitesApp({super.key});

  @override
  State<CampusBitesApp> createState() => _CampusBitesAppState();
}

class _CampusBitesAppState extends State<CampusBitesApp> {
  final _session = DemoSession();
  late final _router = createRouter(_session);

  @override
  void dispose() {
    _router.dispose();
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProviderScope(
    child: SessionScope(
      session: _session,
      child: MaterialApp.router(
        title: 'Campus Bites',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        darkTheme: appDarkTheme,
        themeMode: ThemeMode.system,
        routerConfig: _router,
      ),
    ),
  );
}
