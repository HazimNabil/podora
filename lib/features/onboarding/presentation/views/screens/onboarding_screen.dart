import 'package:auto_route/annotations.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Onboarding Screen')));
  }
}
