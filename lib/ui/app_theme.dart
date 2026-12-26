import 'package:material_ui/material_ui.dart';

/// Зелёная тема Material 3 для окна военкомата и тестов.
final commissariatTheme = _theme(Brightness.light);
final commissariatDarkTheme = _theme(Brightness.dark);

ThemeData _theme(Brightness brightness) {
  const seed = Color(0xFF11654F);
  final base = ColorScheme.fromSeed(seedColor: seed, brightness: brightness);
  final colorScheme = brightness == Brightness.dark
      ? base.copyWith(
          primary: const Color(0xff84dfbd),
          onPrimary: const Color(0xff00382a),
          primaryContainer: const Color(0xff174c3e),
          onPrimaryContainer: const Color(0xffb3f3d9),
          secondaryContainer: const Color(0xff293e38),
          onSecondaryContainer: const Color(0xffd5eae2),
          surface: const Color(0xff18231f),
          surfaceContainerLow: const Color(0xff101815),
          onSurface: const Color(0xffe6f0eb),
          onSurfaceVariant: const Color(0xffb0c5bb),
          outlineVariant: const Color(0xff354740),
        )
      : base.copyWith(
          primary: seed,
          onPrimary: Colors.white,
          primaryContainer: const Color(0xffd9efe6),
          onPrimaryContainer: const Color(0xff104834),
          secondaryContainer: const Color(0xffe6eeea),
          onSecondaryContainer: const Color(0xff26473c),
          surface: Colors.white,
          surfaceContainerLow: const Color(0xfff3f6f5),
          onSurface: const Color(0xff192e28),
          onSurfaceVariant: const Color(0xff50635d),
          outlineVariant: const Color(0xffd5e0dc),
        );
  const radius = 9.0;
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
  final fieldBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius),
    borderSide: BorderSide(color: colorScheme.outline),
  );

  return ThemeData(
    colorScheme: colorScheme,
    useMaterial3: true,
    scaffoldBackgroundColor: colorScheme.surfaceContainerLow,
    visualDensity: VisualDensity.standard,
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: colorScheme.surface,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      actionsPadding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      titleTextStyle: TextStyle(color: colorScheme.onSurface, fontSize: 22, fontWeight: FontWeight.w600),
      contentTextStyle: TextStyle(color: colorScheme.onSurface, fontSize: 16, height: 1.4),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: fieldBorder,
      enabledBorder: fieldBorder,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: BorderSide(color: colorScheme.error),
      ),
      floatingLabelStyle: TextStyle(color: colorScheme.primary),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, 44),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: shape,
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(0, 44),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: shape,
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 3),
      minTileHeight: 62,
      selectedTileColor: colorScheme.primaryContainer,
      selectedColor: colorScheme.onPrimaryContainer,
      iconColor: colorScheme.primary,
      titleTextStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colorScheme.onSurface),
      subtitleTextStyle: TextStyle(fontSize: 14, height: 1.35, color: colorScheme.onSurfaceVariant),
    ),
    dividerTheme: DividerThemeData(color: colorScheme.outlineVariant, thickness: 1, space: 1),
    checkboxTheme: CheckboxThemeData(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))),
    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  );
}
