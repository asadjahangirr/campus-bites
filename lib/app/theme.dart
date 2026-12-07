import 'package:material_ui/material_ui.dart';

const cream = Color(0xFFFAF5EB);
const paper = Color(0xFFFFFCF7);
const ink = Color(0xFF292C24);
const muted = Color(0xFF625F53);
const lineColor = Color(0xFFE8DDCB);
const rust = Color(0xFF994529);
const clay = Color(0xFFF4DED0);
const olive = Color(0xFF3A4935);
const sage = Color(0xFFE5EAD9);
const oat = Color(0xFFF1E8D8);

final appTheme = _buildTheme();

ThemeData _buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: rust,
      onPrimary: Colors.white,
      secondary: olive,
      surface: paper,
      onSurface: ink,
      outline: lineColor,
    ),
    scaffoldBackgroundColor: cream,
    dividerColor: lineColor,
  );
  return base.copyWith(
    textTheme: base.textTheme
        .apply(bodyColor: ink, displayColor: ink)
        .copyWith(
          headlineLarge: const TextStyle(
            color: ink,
            fontFamily: 'serif',
            fontSize: 38,
            height: 1.08,
            fontWeight: FontWeight.w700,
            letterSpacing: -1.3,
          ),
          headlineMedium: const TextStyle(
            color: ink,
            fontFamily: 'serif',
            fontSize: 28,
            height: 1.13,
            fontWeight: FontWeight.w700,
            letterSpacing: -.55,
          ),
          titleLarge: const TextStyle(
            color: ink,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
          titleMedium: const TextStyle(
            color: ink,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
          bodyMedium: const TextStyle(fontSize: 14, color: muted, height: 1.4),
        ),
    appBarTheme: const AppBarTheme(
      backgroundColor: cream,
      surfaceTintColor: Colors.transparent,
      foregroundColor: ink,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: ink,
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
        minimumSize: const Size(0, 46),
        side: const BorderSide(color: lineColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: paper,
      hintStyle: const TextStyle(color: muted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: lineColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: lineColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: rust, width: 1.5),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      indicatorColor: clay,
      backgroundColor: paper,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: 68,
      labelTextStyle: const WidgetStatePropertyAll(
        TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: ink),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected) ? rust : muted,
        ),
      ),
    ),
  );
}
