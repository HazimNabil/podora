import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/widgets/app_logo.dart';
import 'package:podora/features/auth/presentation/views/widgets/google_auth_button.dart';
import 'package:podora/features/auth/presentation/views/widgets/or_divider.dart';
import 'package:podora/features/auth/presentation/views/widgets/sign_up_footer.dart';
import 'package:podora/features/auth/presentation/views/widgets/sign_up_form.dart';

@RoutePage()
class SignUpScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const .symmetric(horizontal: 20, vertical: 24),
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    const AppLogo(),
                    const Spacer(),
                    Text(
                      'auth.signUpTitle'.tr(),
                      style: AppTextStyles.bold28(context),
                    ),
                    SizedBox(height: context.h(6)),
                    Text(
                      'auth.signUpSubtitle'.tr(),
                      style: AppTextStyles.regular14(context),
                    ),
                    SizedBox(height: context.h(20)),
                    const SignUpForm(),
                    SizedBox(height: context.h(20)),
                    const OrDivider(),
                    SizedBox(height: context.h(20)),
                    const GoogleAuthButton(labelKey: 'auth.signUpWithGoogle'),
                    const Spacer(),
                    const Center(child: SignUpFooter()),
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
