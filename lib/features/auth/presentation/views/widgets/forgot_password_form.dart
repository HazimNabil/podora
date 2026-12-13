import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/utils/form_validators.dart';
import 'package:podora/core/widgets/custom_button.dart';
import 'package:podora/core/widgets/custom_labeled_text_field.dart';

class ForgotPasswordForm extends HookWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = useMemoized(GlobalKey<FormState>.new);
    final emailController = useTextEditingController();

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
            validator: FormValidators.email,
            keyboardType: .emailAddress,
            textInputAction: .done,
            autofillHints: const [AutofillHints.email],
          ),
          SizedBox(height: context.h(16)),
          CustomButton(onPressed: () {}, text: 'auth.sendResetLink'.tr()),
        ],
      ),
    );
  }
}
