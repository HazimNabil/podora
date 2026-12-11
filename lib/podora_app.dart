import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/l10n/locale_keys.g.dart';
import 'package:podora/core/theme/app_theme.dart';

class PodoraApp extends StatelessWidget {
  const PodoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
      designSize: const Size(390, 884),
      minTextAdapt: true,
      autoRebuild: false,
      child: MaterialApp(
        onGenerateTitle: (context) => LocaleKeys.app_name.tr(),
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
      ),
    );
  }
}
