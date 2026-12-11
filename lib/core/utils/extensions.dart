import 'package:material_ui/material_ui.dart';

extension ThemeX on BuildContext {
  ColorScheme get _scheme => Theme.of(this).colorScheme;

  Color get primaryColor => _scheme.primary;
  Color get onPrimaryColor => _scheme.onPrimary;
  Color get secondaryColor => _scheme.secondary;
  Color get onSecondaryColor => _scheme.onSecondary;
  Color get secondaryContainerColor => _scheme.secondaryContainer;
  Color get onSecondaryContainerColor => _scheme.onSecondaryContainer;

  Color get errorColor => _scheme.error;
  Color get onErrorColor => _scheme.onError;
  Color get errorContainerColor => _scheme.errorContainer;
  Color get onErrorContainerColor => _scheme.onErrorContainer;

  Color get backgroundColor => _scheme.surface;
  Color get cardColor => _scheme.surfaceContainerLowest;
  Color get surfaceLowColor => _scheme.surfaceContainerLow;
  Color get surfaceColor => _scheme.surfaceContainer;
  Color get surfaceHighColor => _scheme.surfaceContainerHigh;
  Color get surfaceHighestColor => _scheme.surfaceContainerHighest;

  Color get primaryTextColor => _scheme.onSurface;
  Color get secondaryTextColor => _scheme.onSurfaceVariant;
  Color get borderColor => _scheme.outlineVariant;
  Color get outlineColor => _scheme.outline;
}
