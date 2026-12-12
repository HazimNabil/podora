import 'package:auto_route/annotations.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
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
            children: [
              const OnboardingHeader(pageNumber: 0),
              SizedBox(height: context.h(160.5)),
              const Expanded(child: OnboardingPageView()),
            ],
          ),
        ),
      ),
    );
  }
}
