import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';

class SignUpFooter extends HookWidget {
  final VoidCallback onSignInTap;

  const new({super.key, required this.onSignInTap});

  @override
  Widget build(BuildContext context) {
    final recognizer = useMemoized(
      () => TapGestureRecognizer()..onTap = onSignInTap,
    );
    useEffect(() => recognizer.dispose, [recognizer]);

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'auth.alreadyHaveAccount'.tr(),
            style: AppTextStyles.regular14(context),
          ),
          const TextSpan(text: ' '),
          TextSpan(
            text: 'auth.signIn'.tr(),
            style: AppTextStyles.semiBold14(context)
                .copyWith(color: context.primaryColor),
            recognizer: recognizer,
          ),
        ],
      ),
      textAlign: .center,
    );
  }
}
