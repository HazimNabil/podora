import 'package:auto_route/annotations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/constants/app_assets.dart';
import 'package:podora/features/onboarding/presentation/views/widgets/onboarding_header.dart';
import 'package:podora/features/onboarding/presentation/views/widgets/onboarding_page.dart';

@RoutePage()
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: 20, vertical: 24),
          child: Column(
            children: [
              OnboardingHeader(pageNumber: 0),
              Spacer(),
              OnboardingPage(image: AppAssets.onboardingStep1, pageNumber: 0),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
