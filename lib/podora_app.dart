import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/router/app_router.dart';
import 'package:podora/core/theme/app_theme.dart';

class PodoraApp extends StatelessWidget {
  static final _router = AppRouter();

  const PodoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
      designSize: const Size(390, 884),
      minTextAdapt: true,
      autoRebuild: false,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: [
          ...context.localizationDelegates,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        routerConfig: _router.config(),
      ),
    );
  }
}
