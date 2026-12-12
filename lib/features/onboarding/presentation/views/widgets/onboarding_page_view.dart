import 'package:material_ui/material_ui.dart';
import 'package:podora/core/constants/app_assets.dart';
import 'package:podora/features/onboarding/presentation/views/widgets/onboarding_page.dart';

class OnboardingPageView extends StatelessWidget {
  final PageController _pageController;
  final ValueChanged<int> _onPageChanged;
  

  const new({
    super.key,
    required this._pageController,
    required this._onPageChanged,
  });

  static const _images = [
    AppAssets.onboardingStep1,
    AppAssets.onboardingStep2,
    AppAssets.onboardingStep3,
  ];

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      itemCount: _images.length,
      onPageChanged: _onPageChanged,
      itemBuilder: (context, index) {
        return Padding(
          padding: const .symmetric(horizontal: 8.0),
          child: OnboardingPage(image: _images[index], pageNumber: index),
        );
      },
    );
  }
}
