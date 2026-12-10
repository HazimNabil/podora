import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_theme.dart';

class PodoraApp extends StatelessWidget {
  const PodoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Podora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
    );
  }
}
