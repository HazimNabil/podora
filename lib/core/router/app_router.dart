import 'package:auto_route/auto_route.dart';
import 'package:podora/features/onboarding/presentation/views/screens/onboarding_screen.dart';
import 'package:podora/features/auth/presentation/views/screens/sign_in_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    CupertinoRoute(page: OnboardingRoute.page, initial: true),
    CupertinoRoute(page: SignInRoute.page),
  ];
}
