import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/constants/app_assets.dart';
import 'package:podora/core/constants/cache_keys.dart';
import 'package:podora/core/router/app_router.dart';
import 'package:podora/core/utils/cache_helper.dart';
import 'package:podora/core/widgets/custom_button.dart';
import 'package:podora/features/onboarding/presentation/views/widgets/dot_indicator.dart';
import 'package:podora/features/onboarding/presentation/views/widgets/onboarding_header.dart';
import 'package:podora/features/onboarding/presentation/views/widgets/onboarding_page_view.dart';

@RoutePage()
class OnboardingScreen extends HookWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pageController = usePageController();
    final currentPage = useValueNotifier(0);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const .symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              ValueListenableBuilder(
                valueListenable: currentPage,
                builder: (_, page, _) => OnboardingHeader(
                  pageNumber: page,
                  onBack: () => pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  ),
                  onSkip: () => _navigateToSignIn(context),
                ),
              ),
              const Spacer(),
              SizedBox(
                height: context.h(402),
                child: OnboardingPageView(
                  pageController: pageController,
                  onPageChanged: (page) => currentPage.value = page,
                ),
              ),
              const SizedBox(height: 24),
              ValueListenableBuilder(
                valueListenable: currentPage,
                builder: (_, page, _) => DotIndicator(pageNumber: page),
              ),
              const Spacer(),
              ValueListenableBuilder(
                valueListenable: currentPage,
                builder: (_, page, _) {
                  return CustomButton(
                    onPressed: () =>
                        _handleOnboardingAction(page, pageController, context),
                    text: page == 2
                        ? 'onboarding.getStarted'.tr()
                        : 'onboarding.next'.tr(),
                    icon: context.locale.languageCode == 'ar'
                        ? AppAssets.arrowBack
                        : AppAssets.arrowForward,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToSignIn(BuildContext context) {
    context.replaceRoute(const SignInRoute());
    CacheHelper.setData(CacheKeys.hasSeenOnboarding, true);
  }

  void _handleOnboardingAction(
    int page,
    PageController pageController,
    BuildContext context,
  ) {
    if (page < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _navigateToSignIn(context);
    }
  }
}
