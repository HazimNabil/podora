import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/router/app_router.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';

class SignInFooter extends HookWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final recognizer = useMemoized(
      () => TapGestureRecognizer()..onTap = () => _onSignUpTap(context),
    );
    useEffect(() => recognizer.dispose, [recognizer]);

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'auth.newToPodora'.tr(),
            style: AppTextStyles.regular14(context),
          ),
          const TextSpan(text: ' '),
          TextSpan(
            text: 'auth.createAccount'.tr(),
            style: AppTextStyles.semiBold14(context)
                .copyWith(color: context.primaryColor),
            recognizer: recognizer,
          ),
        ],
      ),
      textAlign: .center,
    );
  }

  void _onSignUpTap(BuildContext context) {
    context.pushRoute(const SignUpRoute());
  }
}
