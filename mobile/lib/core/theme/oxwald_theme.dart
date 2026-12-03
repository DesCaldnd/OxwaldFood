import 'package:material_ui/material_ui.dart';

class OxwaldColors {
  OxwaldColors._();

  // Brand & Surfaces
  static const Color background = Color(0xFF110D22);
  static const Color surface = Color(0xFF1D1738);
  static const Color surfaceElevated = Color(0xFF251E47);
  static const Color primaryViolet = Color(0xFF7C3AED);
  static const Color primaryVioletSoft = Color(0xFF9F67FF);
  static const Color borderViolet = Color(0x407C3AED); // 25% opacity

  // Accents
  static const Color electricBlue = Color(0xFF3B82F6);
  static const Color mintCyan = Color(0xFF2DD4BF);

  // Semantic Expiry States
  static const Color amberWarning = Color(0xFFF59E0B);
  static const Color roseUrgent = Color(0xFFF43F5E);

  // Text
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFA8A3C2);
  static const Color textMuted = Color(0xFF777196);

  static Color expiryColor(Duration remaining, {bool isOpened = false}) {
    final hours = remaining.inHours;
    if (hours <= 24) return roseUrgent;
    if (remaining.inDays <= 3 || isOpened) return amberWarning;
    return mintCyan;
  }

  static String formatRemainingRu(DateTime expiresAt, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final diff = expiresAt.difference(current);
    if (diff.isNegative) {
      final overdueDays = diff.inDays.abs();
      if (overdueDays == 0) return 'Просрочено сегодня';
      return 'Просрочено ${_pluralDays(overdueDays)}';
    }
    if (diff.inHours < 24) {
      final hrs = diff.inHours.clamp(1, 23);
      return 'Осталось $hrs ч';
    }
    final days = (diff.inHours / 24).ceil();
    return 'Ещё ${_pluralDays(days)}';
  }

  static String _pluralDays(int n) {
    final mod100 = n % 100;
    final mod10 = n % 10;
    if (mod100 >= 11 && mod100 <= 14) return '$n дн.';
    if (mod10 == 1) return '$n день';
    if (mod10 >= 2 && mod10 <= 4) return '$n дня';
    return '$n дн.';
  }

  static String formatShortDateRu(DateTime dt) {
    const months = [
      'янв',
      'фев',
      'мар',
      'апр',
      'май',
      'июн',
      'июл',
      'авг',
      'сен',
      'окт',
      'ноя',
      'дек',
    ];
    final day = dt.day.toString().padLeft(2, '0');
    final m = months[dt.month - 1];
    return '$day $m ${dt.year}';
  }

  static String formatNumericDate(DateTime dt) {
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    return '$d.$m.${dt.year}';
  }
}

class OxwaldTheme {
  OxwaldTheme._();

  static ThemeData darkTheme() {
    const colorScheme = ColorScheme.dark(
      primary: OxwaldColors.primaryViolet,
      onPrimary: Colors.white,
      secondary: OxwaldColors.electricBlue,
      onSecondary: Colors.white,
      tertiary: OxwaldColors.mintCyan,
      onTertiary: Color(0xFF0A1F1C),
      surface: OxwaldColors.surface,
      onSurface: OxwaldColors.textPrimary,
      surfaceContainerHighest: OxwaldColors.surfaceElevated,
      error: OxwaldColors.roseUrgent,
      onError: Colors.white,
      outline: OxwaldColors.borderViolet,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: OxwaldColors.background,
      canvasColor: OxwaldColors.background,
      cardTheme: CardThemeData(
        color: OxwaldColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: OxwaldColors.borderViolet, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: OxwaldColors.background,
        foregroundColor: OxwaldColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: OxwaldColors.textPrimary,
          letterSpacing: -0.3,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: OxwaldColors.surface,
        indicatorColor: OxwaldColors.primaryViolet.withValues(alpha: 0.28),
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? OxwaldColors.textPrimary : OxwaldColors.textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? OxwaldColors.mintCyan : OxwaldColors.textSecondary,
            size: 24,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: OxwaldColors.surfaceElevated,
        hintStyle: const TextStyle(color: OxwaldColors.textMuted),
        labelStyle: const TextStyle(color: OxwaldColors.textSecondary),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: OxwaldColors.borderViolet),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: OxwaldColors.borderViolet),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: OxwaldColors.electricBlue, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: OxwaldColors.electricBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: OxwaldColors.textPrimary,
          side: const BorderSide(color: OxwaldColors.borderViolet),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: OxwaldColors.surfaceElevated,
        selectedColor: OxwaldColors.primaryViolet,
        disabledColor: OxwaldColors.surface,
        labelStyle: const TextStyle(color: OxwaldColors.textPrimary, fontSize: 13),
        side: const BorderSide(color: OxwaldColors.borderViolet),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: OxwaldColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: OxwaldColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: OxwaldColors.borderViolet),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: OxwaldColors.surfaceElevated,
        contentTextStyle: const TextStyle(color: OxwaldColors.textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: OxwaldColors.borderViolet),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: OxwaldColors.borderViolet,
        thickness: 1,
      ),
    );
  }
}
