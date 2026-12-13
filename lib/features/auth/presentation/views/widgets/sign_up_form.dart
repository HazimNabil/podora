import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/utils/form_validators.dart';
import 'package:podora/core/widgets/custom_button.dart';
import 'package:podora/core/widgets/custom_labeled_text_field.dart';

class SignUpForm extends HookWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final nameController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();

    return Form(
      key: formKey,
      autovalidateMode: .onUserInteraction,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          CustomLabeledTextField(
            label: 'auth.fullName'.tr(),
            hintText: 'auth.fullNameHint'.tr(),
            controller: nameController,
            validator: FormValidators.fullName,
            keyboardType: .name,
            textInputAction: .next,
            autofillHints: const [AutofillHints.name],
          ),
          SizedBox(height: context.h(14)),
          CustomLabeledTextField(
            label: 'auth.email'.tr(),
            hintText: 'auth.emailHint'.tr(),
            controller: emailController,
            validator: FormValidators.email,
            keyboardType: .emailAddress,
            textInputAction: .next,
            autofillHints: const [AutofillHints.email],
          ),
          SizedBox(height: context.h(14)),
          CustomLabeledTextField(
            label: 'auth.password'.tr(),
            hintText: 'auth.newPasswordHint'.tr(),
            controller: passwordController,
            validator: FormValidators.newPassword,
            isPassword: true,
            textInputAction: .next,
            autofillHints: const [AutofillHints.newPassword],
          ),
          SizedBox(height: context.h(14)),
          CustomLabeledTextField(
            label: 'auth.confirmPassword'.tr(),
            hintText: 'auth.confirmPasswordHint'.tr(),
            controller: confirmPasswordController,
            validator: (value) =>
                FormValidators.confirmPassword(value, passwordController.text),
            isPassword: true,
            textInputAction: .done,
            autofillHints: const [AutofillHints.newPassword],
          ),
          SizedBox(height: context.h(14)),
          Padding(
            padding: .only(top: context.h(8)),
            child: CustomButton(
              onPressed: () {},
              text: 'auth.createAccount'.tr(),
            ),
          ),
        ],
      ),
    );
  }
}
