import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';
import 'package:podora/core/widgets/custom_back_button.dart';
import 'package:podora/features/auth/presentation/views/widgets/forgot_password_form.dart';

@RoutePage()
class ForgotPasswordScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const .symmetric(horizontal: 20, vertical: 24),
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    Align(
                      alignment: .centerStart,
                      child: CustomBackButton(onPressed: () => context.pop()),
                    ),
                    const Spacer(),
                    Text(
                      'auth.resetPasswordTitle'.tr(),
                      style: AppTextStyles.bold36(context),
                    ),
                    SizedBox(height: context.h(6)),
                    Text(
                      'auth.resetPasswordSubtitle'.tr(),
                      style: AppTextStyles.regular14(context),
                    ),
                    SizedBox(height: context.h(24)),
                    const ForgotPasswordForm(),
                    const Spacer(),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: Text(
                        'auth.backToSignIn'.tr(),
                        style: AppTextStyles.semiBold14(context)
                            .copyWith(color: context.primaryColor),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
