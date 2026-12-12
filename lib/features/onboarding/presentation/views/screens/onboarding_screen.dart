import 'package:auto_route/annotations.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/features/onboarding/presentation/views/widgets/dot_indicator.dart';
import 'package:podora/features/onboarding/presentation/views/widgets/onboarding_header.dart';
import 'package:podora/features/onboarding/presentation/views/widgets/onboarding_page_view.dart';

@RoutePage()
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const .symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              const OnboardingHeader(pageNumber: 0),
              const Spacer(),
              SizedBox(
                height: context.h(402),
                child: const OnboardingPageView(),
              ),
              const SizedBox(height: 24),
              const DotIndicator(pageNumber: 0),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
