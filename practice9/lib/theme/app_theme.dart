import 'package:flutter/material.dart';

abstract final class AppTheme {
  static final ThemeData light = _build(
    ColorScheme.fromSeed(
      seedColor: const Color(0xFF25745D),
      brightness: Brightness.light,
    ).copyWith(
      surface: const Color(0xFFF2F7F4),
      onSurface: const Color(0xFF172B24),
      surfaceContainerLow: const Color(0xFFFFFFFF),
      surfaceContainerHigh: const Color(0xFFDCEFE5),
      primary: const Color(0xFF21654F),
      onPrimary: Colors.white,
    ),
  );

  static final ThemeData dark = _build(
    ColorScheme.fromSeed(
      seedColor: const Color(0xFF25745D),
      brightness: Brightness.dark,
    ).copyWith(
      surface: const Color(0xFF101A17),
      onSurface: const Color(0xFFE5F4ED),
      surfaceContainerLow: const Color(0xFF1D2D27),
      surfaceContainerHigh: const Color(0xFF233930),
      primary: const Color(0xFF95D9BE),
      onPrimary: const Color(0xFF102E23),
    ),
  );

  // Компоненты оформляются одинаково, а цвета берутся из текущей схемы.
  static ThemeData _build(ColorScheme colors) {
    final base = ThemeData(useMaterial3: true, colorScheme: colors);
    final text = base.textTheme.apply(
      bodyColor: colors.onSurface,
      displayColor: colors.onSurface,
    );
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: colors.outlineVariant),
    );

    return base.copyWith(
      scaffoldBackgroundColor: colors.surface,
      textTheme: text,
      appBarTheme: AppBarThemeData(
        centerTitle: true,
        backgroundColor: colors.surfaceContainerHigh,
        foregroundColor: colors.onSurface,
        scrolledUnderElevation: 0,
        actionsIconTheme: IconThemeData(color: colors.primary),
      ),
      cardTheme: CardThemeData(
        color: colors.surfaceContainerLow,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      iconTheme: IconThemeData(color: colors.primary),
      listTileTheme: ListTileThemeData(
        iconColor: colors.primary,
        textColor: colors.onSurface,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        // Одна настройка применяется к кнопкам загрузки, входа и регистрации.
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colors.surfaceContainerLow,
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: colors.primary, width: 2),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surfaceContainerHigh,
        indicatorColor: colors.primaryContainer,
      ),
    );
  }
}
