import 'package:material_ui/material_ui.dart';
import 'package:podora/core/constants/app_assets.dart';
import 'package:podora/features/onboarding/presentation/views/widgets/onboarding_page.dart';

class OnboardingPageView extends StatelessWidget {
  const new({super.key});

  static const _images = [
    AppAssets.onboardingStep1,
    AppAssets.onboardingStep2,
    AppAssets.onboardingStep3,
  ];

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      itemCount: _images.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const .symmetric(horizontal: 8.0),
          child: OnboardingPage(image: _images[index], pageNumber: index),
        );
      },
    );
  }
}
