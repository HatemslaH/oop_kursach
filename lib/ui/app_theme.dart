import 'package:material_ui/material_ui.dart';

/// Зелёная тема Material 3 для окна военкомата и тестов.
ThemeData get commissariatTheme {
  const seed = Color(0xFF1B5E20);
  final colorScheme = ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light);
  const radius = 12.0;
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
  final fieldBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius),
    borderSide: BorderSide(color: colorScheme.outlineVariant),
  );

  return ThemeData(
    colorScheme: colorScheme,
    useMaterial3: true,
    scaffoldBackgroundColor: colorScheme.surfaceContainerLow,
    visualDensity: VisualDensity.standard,
    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      toolbarHeight: 64,
      titleTextStyle: TextStyle(color: colorScheme.onPrimary, fontSize: 22, fontWeight: FontWeight.w600),
    ),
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
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 28),
      actionsPadding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      titleTextStyle: TextStyle(color: colorScheme.onSurface, fontSize: 22, fontWeight: FontWeight.w600),
      contentTextStyle: TextStyle(color: colorScheme.onSurface, fontSize: 16, height: 1.4),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: colorScheme.surface,
      indicatorColor: colorScheme.primaryContainer,
      indicatorShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      useIndicator: true,
      minWidth: 96,
      groupAlignment: -1,
      selectedIconTheme: IconThemeData(color: colorScheme.onPrimaryContainer, size: 24),
      unselectedIconTheme: IconThemeData(color: colorScheme.onSurfaceVariant, size: 24),
      selectedLabelTextStyle: TextStyle(color: colorScheme.primary, fontSize: 12, fontWeight: FontWeight.w600),
      unselectedLabelTextStyle: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 12),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceContainerLow,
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      minTileHeight: 72,
      selectedTileColor: colorScheme.primaryContainer,
      selectedColor: colorScheme.onPrimaryContainer,
      iconColor: colorScheme.primary,
      titleTextStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colorScheme.onSurface),
      subtitleTextStyle: TextStyle(fontSize: 14, height: 1.35, color: colorScheme.onSurfaceVariant),
    ),
    dividerTheme: DividerThemeData(color: colorScheme.outlineVariant, thickness: 1, space: 1),
    checkboxTheme: CheckboxThemeData(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))),
    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  );
}
