import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/l10n/localization_constants.dart';
import 'package:podora/core/utils/cache_helper.dart';
import 'package:podora/firebase_options.dart';
import 'package:podora/podora_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    EasyLocalization.ensureInitialized(),
    CacheHelper.init(),
    Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
  ]);
  runApp(
    EasyLocalization(
      path: LocalizationConstants.path,
      supportedLocales: LocalizationConstants.supportedLocales,
      startLocale: LocalizationConstants.startLocale,
      child: const PodoraApp(),
    ),
  );
}
