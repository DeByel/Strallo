import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

abstract final class AppTheme {
  static final dark = _build(_darkScheme);
  static final light = _build(_lightScheme);

  static const _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: StralloColors.orange,
    onPrimary: StralloColors.bg,
    primaryContainer: StralloColors.orange,
    onPrimaryContainer: StralloColors.bg,
    secondary: StralloColors.muted,
    onSecondary: StralloColors.bg,
    secondaryContainer: StralloColors.surfaceLight,
    onSecondaryContainer: StralloColors.ink,
    error: StralloColors.error,
    onError: StralloColors.bg,
    surface: StralloColors.bg,
    onSurface: StralloColors.ink,
    surfaceContainerLow: StralloColors.surface,
    surfaceContainer: StralloColors.surfaceLight,
    surfaceContainerHigh: StralloColors.surfaceLight,
    surfaceContainerHighest: StralloColors.surfaceLight,
    onSurfaceVariant: StralloColors.muted,
    outline: StralloColors.mutedDark,
    outlineVariant: StralloColors.line,
    inverseSurface: StralloColors.ink,
    onInverseSurface: StralloColors.bg,
    inversePrimary: StralloColors.lightPrimary,
  );

  static const _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: StralloColors.lightPrimary,
    onPrimary: StralloColors.lightSurface,
    primaryContainer: StralloColors.orange,
    onPrimaryContainer: StralloColors.bg,
    secondary: StralloColors.lightMuted,
    onSecondary: StralloColors.lightSurface,
    secondaryContainer: StralloColors.lightContainer,
    onSecondaryContainer: StralloColors.bg,
    error: StralloColors.lightError,
    onError: StralloColors.lightSurface,
    surface: StralloColors.ink,
    onSurface: StralloColors.bg,
    surfaceContainerLow: StralloColors.lightSurface,
    surfaceContainer: StralloColors.lightContainer,
    surfaceContainerHigh: StralloColors.lightContainer,
    surfaceContainerHighest: StralloColors.lightContainer,
    onSurfaceVariant: StralloColors.lightMuted,
    outline: StralloColors.lightMuted,
    outlineVariant: StralloColors.lightLine,
    inverseSurface: StralloColors.bg,
    onInverseSurface: StralloColors.ink,
    inversePrimary: StralloColors.orange,
  );

  static ThemeData _build(ColorScheme colors) => ThemeData(
    useMaterial3: true,
    colorScheme: colors,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colors.surfaceContainerLow,
      elevation: StralloShape.elevation,
      indicatorColor: colors.primaryContainer,
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? colors.onPrimaryContainer
              : colors.onSurfaceVariant,
        ),
      ),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.focused) ||
            states.contains(WidgetState.pressed)) {
          return StralloColors.orangeLight.withValues(alpha: 0.2);
        }
        return null;
      }),
    ),
  );
}
