import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

/// TradeBill's look: warm paper ground, white grouped cards, near-black ink
/// and one confident blue. Built on the kit's [AppTheme] so every kit widget
/// keeps working; only colours and component shapes change.
///
/// All brand colours live here: features read them from the theme
/// (`context.colors`), never as hex.
abstract final class TradeBillTheme {
  static const _blue = Color(0xFF2347D6);
  static const _ink = Color(0xFF15171C);
  static const _muted = Color(0xFF5C6270);
  static const _ground = Color(0xFFF6F5F2);
  static const _line = Color(0xFFE2E0DA);
  static const _hairline = Color(0xFFEEEDE9);
  static const _paidGreen = Color(0xFF16794A);
  static const _paidGreenBg = Color(0xFFDDF3E6);

  static const _base = AppTheme(seedColor: _blue);

  /// Corner radius of buttons and grouped cards.
  static const _radius = 18.0;
  static const _fieldRadius = 14.0;

  static ThemeData get light {
    final seeded = ColorScheme.fromSeed(seedColor: _blue);
    final colors = seeded.copyWith(
      primary: _blue,
      onPrimary: Colors.white,
      surface: _ground,
      onSurface: _ink,
      onSurfaceVariant: _muted,
      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: Colors.white,
      surfaceContainer: const Color(0xFFF0EFEB),
      surfaceContainerHigh: const Color(0xFFEAE8E3),
      surfaceContainerHighest: const Color(0xFFE4E2DC),
      outline: const Color(0xFFB9B6AE),
      outlineVariant: _line,
      inverseSurface: _ink,
      onInverseSurface: Colors.white,
      tertiaryContainer: _paidGreenBg,
      onTertiaryContainer: _paidGreen,
    );
    return _finish(_base.light, colors, hairline: _hairline);
  }

  static ThemeData get dark {
    final seeded = ColorScheme.fromSeed(
      seedColor: _blue,
      brightness: Brightness.dark,
    );
    final colors = seeded.copyWith(
      surface: const Color(0xFF111215),
      surfaceContainerLowest: const Color(0xFF1B1C20),
      surfaceContainerLow: const Color(0xFF1B1C20),
      surfaceContainer: const Color(0xFF222328),
      surfaceContainerHigh: const Color(0xFF2A2B31),
      surfaceContainerHighest: const Color(0xFF33353B),
      outlineVariant: const Color(0xFF34363C),
      inverseSurface: const Color(0xFFF1F0EC),
      onInverseSurface: _ink,
    );
    return _finish(_base.dark, colors, hairline: const Color(0xFF2B2D32));
  }

  static ThemeData _finish(
    ThemeData base,
    ColorScheme colors, {
    required Color hairline,
  }) {
    const buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(_radius)),
    );
    const fieldShape = BorderRadius.all(Radius.circular(_fieldRadius));
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: fieldShape,
          borderSide: BorderSide(color: color, width: width),
        );
    final text = base.textTheme.apply(
      bodyColor: colors.onSurface,
      displayColor: colors.onSurface,
    );

    return base.copyWith(
      colorScheme: colors,
      scaffoldBackgroundColor: colors.surface,
      dividerColor: hairline,
      dividerTheme: DividerThemeData(color: hairline, thickness: 1, space: 1),
      textTheme: text.copyWith(
        headlineLarge: text.headlineLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.6,
        ),
        headlineMedium: text.headlineMedium?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
          height: 1.15,
        ),
        headlineSmall: text.headlineSmall?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleLarge: text.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        labelLarge: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      appBarTheme: base.appBarTheme.copyWith(
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        titleTextStyle: text.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colors.surfaceContainerLowest,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(_radius)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceContainerLowest,
        floatingLabelStyle: TextStyle(
          color: colors.primary,
          fontWeight: FontWeight.w600,
        ),
        labelStyle: TextStyle(color: colors.onSurfaceVariant),
        hintStyle: TextStyle(color: colors.onSurfaceVariant),
        helperStyle: TextStyle(color: colors.onSurfaceVariant),
        border: border(colors.outlineVariant),
        enabledBorder: border(colors.outlineVariant),
        focusedBorder: border(colors.primary, 1.6),
        errorBorder: border(colors.error),
        focusedErrorBorder: border(colors.error, 1.6),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.md,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.inverseSurface,
          foregroundColor: colors.onInverseSurface,
          minimumSize: const Size(64, 56),
          shape: buttonShape,
          textStyle: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.onSurface,
          backgroundColor: colors.surfaceContainerLowest,
          minimumSize: const Size(64, 56),
          side: BorderSide(color: colors.outlineVariant),
          shape: buttonShape,
          textStyle: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colors.inverseSurface,
        foregroundColor: colors.onInverseSurface,
        elevation: 2,
        shape: buttonShape,
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: colors.surfaceContainerLowest,
        selectedColor: colors.inverseSurface,
        side: BorderSide(color: colors.outlineVariant),
        shape: const StadiumBorder(),
        labelStyle: text.labelLarge,
        secondaryLabelStyle: text.labelLarge?.copyWith(
          color: colors.onInverseSurface,
        ),
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(horizontal: Space.sm),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          foregroundColor: colors.onSurface,
          backgroundColor: colors.surfaceContainerLowest,
          selectedBackgroundColor: colors.inverseSurface,
          selectedForegroundColor: colors.onInverseSurface,
          side: BorderSide(color: colors.outlineVariant),
        ),
      ),
      switchTheme: SwitchThemeData(
        trackOutlineColor: WidgetStatePropertyAll(colors.outlineVariant),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        indicatorColor: colors.primaryContainer,
        elevation: 0,
        height: 68,
        labelTextStyle: WidgetStatePropertyAll(
          text.labelSmall?.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
          ),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(24)),
        ),
      ),
      searchBarTheme: SearchBarThemeData(
        backgroundColor: WidgetStatePropertyAll(colors.surfaceContainerLowest),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        elevation: const WidgetStatePropertyAll(0),
        side: WidgetStatePropertyAll(BorderSide(color: colors.outlineVariant)),
        shape: const WidgetStatePropertyAll(StadiumBorder()),
        constraints: const BoxConstraints(minHeight: 48),
      ),
      listTileTheme: base.listTileTheme.copyWith(
        iconColor: colors.onSurfaceVariant,
        titleTextStyle: text.bodyLarge?.copyWith(color: colors.onSurface),
      ),
    );
  }
}
