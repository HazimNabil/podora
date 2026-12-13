import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';
import 'package:podora/core/widgets/custom_button.dart';
import 'package:podora/core/widgets/custom_labeled_text_field.dart';

class SignInForm extends HookWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();

    return Form(
      key: formKey,
      autovalidateMode: .onUserInteraction,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          CustomLabeledTextField(
            label: 'auth.email'.tr(),
            hintText: 'auth.emailHint'.tr(),
            controller: emailController,
            validator: _validateEmail,
            keyboardType: .emailAddress,
            textInputAction: .next,
            autofillHints: const [AutofillHints.email],
          ),
          SizedBox(height: context.h(16)),
          CustomLabeledTextField(
            label: 'auth.password'.tr(),
            hintText: 'auth.passwordHint'.tr(),
            controller: passwordController,
            validator: _validatePassword,
            isPassword: true,
            textInputAction: .done,
            autofillHints: const [AutofillHints.password],
            labelTrailing: TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: .zero,
                minimumSize: .zero,
                tapTargetSize: .shrinkWrap,
                visualDensity: .compact,
              ),
              child: Text(
                'auth.forgotPassword'.tr(),
                style: AppTextStyles.medium11(context)
                    .copyWith(color: context.primaryColor),
              ),
            ),
          ),
          SizedBox(height: context.h(16)),
          Padding(
            padding: .only(top: context.h(8)),
            child: CustomButton(onPressed: () {}, text: 'auth.signIn'.tr()),
          ),
        ],
      ),
    );
  }
}

String? _validateEmail(String? value) {
  final email = value?.trim() ?? '';
  if (email.isEmpty) {
    return 'auth.validation.emailRequired'.tr();
  }
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
    return 'auth.validation.emailInvalid'.tr();
  }
  return null;
}

String? _validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'auth.validation.passwordRequired'.tr();
  }
  return null;
}
