import 'package:material_ui/material_ui.dart';

abstract final class LocalizationConstants {
  static const path = 'assets/translations';
  static const supportedLocales = [Locale('en'), Locale('ar')];
  static const startLocale = Locale('en');
}
