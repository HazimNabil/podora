import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:podora/core/constants/cache_keys.dart';
import 'package:podora/core/router/app_router.dart';
import 'package:podora/core/utils/cache_helper.dart';

class OnboardingGuard extends AutoRouteGuard {
  @override
  FutureOr<void> onNavigation(NavigationResolver resolver, StackRouter router) {
    final hasSeenOnboarding =
        CacheHelper.getBool(CacheKeys.hasSeenOnboarding) ?? false;
    if (hasSeenOnboarding) {
      resolver.next();
    } else {
      resolver.next(false);
      router.push(const OnboardingRoute());
    }
  }
}
