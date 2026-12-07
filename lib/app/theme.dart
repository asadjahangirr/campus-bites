import 'package:material_ui/material_ui.dart';

class CampusColors {
  const CampusColors.light()
    : cream = const Color(0xFFFAF5EB),
      paper = const Color(0xFFFFFCF7),
      ink = const Color(0xFF292C24),
      muted = const Color(0xFF625F53),
      lineColor = const Color(0xFFE8DDCB),
      rust = const Color(0xFF994529),
      clay = const Color(0xFFF4DED0),
      olive = const Color(0xFF3A4935),
      sage = const Color(0xFFE5EAD9),
      oat = const Color(0xFFF1E8D8);

  const CampusColors.dark()
    : cream = const Color(0xFF221F1A),
      paper = const Color(0xFF302B23),
      ink = const Color(0xFFFFF3E2),
      muted = const Color(0xFFD6C8B7),
      lineColor = const Color(0xFF716758),
      rust = const Color(0xFFF5B094),
      clay = const Color(0xFF554034),
      olive = const Color(0xFFC7DBAC),
      sage = const Color(0xFF39422F),
      oat = const Color(0xFF423A2E);

  final Color cream;
  final Color paper;
  final Color ink;
  final Color muted;
  final Color lineColor;
  final Color rust;
  final Color clay;
  final Color olive;
  final Color sage;
  final Color oat;
}

extension CampusThemeColors on BuildContext {
  CampusColors get campusColors => Theme.of(this).brightness == Brightness.dark
      ? const CampusColors.dark()
      : const CampusColors.light();
}

final appTheme = _buildTheme(const CampusColors.light());
final appDarkTheme = _buildTheme(const CampusColors.dark(), dark: true);

ThemeData _buildTheme(CampusColors p, {bool dark = false}) {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: p.rust,
          brightness: dark ? Brightness.dark : Brightness.light,
        ).copyWith(
          primary: p.rust,
          onPrimary: dark ? p.cream : Colors.white,
          primaryContainer: p.clay,
          onPrimaryContainer: p.rust,
          secondary: p.olive,
          surface: p.paper,
          onSurface: p.ink,
          onSurfaceVariant: p.muted,
          outline: p.lineColor,
        ),
    scaffoldBackgroundColor: p.cream,
    dividerColor: p.lineColor,
  );
  return base.copyWith(
    textTheme: base.textTheme
        .apply(bodyColor: p.ink, displayColor: p.ink)
        .copyWith(
          headlineLarge: TextStyle(
            color: p.ink,
            fontFamily: 'serif',
            fontSize: 38,
            height: 1.08,
            fontWeight: FontWeight.w700,
            letterSpacing: -1.3,
          ),
          headlineMedium: TextStyle(
            color: p.ink,
            fontFamily: 'serif',
            fontSize: 28,
            height: 1.13,
            fontWeight: FontWeight.w700,
            letterSpacing: -.55,
          ),
          titleLarge: TextStyle(
            color: p.ink,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
          titleMedium: TextStyle(
            color: p.ink,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
          bodyMedium: TextStyle(fontSize: 14, color: p.muted, height: 1.4),
        ),
    appBarTheme: AppBarTheme(
      backgroundColor: p.cream,
      surfaceTintColor: Colors.transparent,
      foregroundColor: p.ink,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: p.ink,
        fontWeight: FontWeight.w800,
        fontSize: 18,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 48),
        side: BorderSide(color: p.lineColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: p.paper,
      hintStyle: TextStyle(color: p.muted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: p.lineColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: p.lineColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: p.rust, width: 1.5),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      indicatorColor: p.clay,
      backgroundColor: p.paper,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: 68,
      labelTextStyle: WidgetStatePropertyAll(
        TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: p.ink),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected) ? p.rust : p.muted,
        ),
      ),
    ),
  );
}
