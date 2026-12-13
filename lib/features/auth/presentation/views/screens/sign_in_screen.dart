import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/widgets/app_logo.dart';
import 'package:podora/features/auth/presentation/views/widgets/google_sign_in_button.dart';
import 'package:podora/features/auth/presentation/views/widgets/or_divider.dart';
import 'package:podora/features/auth/presentation/views/widgets/sign_in_footer.dart';
import 'package:podora/features/auth/presentation/views/widgets/sign_in_form.dart';

@RoutePage()
class SignInScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: .symmetric(
                  horizontal: context.w(20),
                  vertical: context.h(24),
                ),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    const AppLogo(),
                    const Spacer(),
                    Text(
                      'auth.welcomeBack'.tr(),
                      style: AppTextStyles.bold28(context),
                    ),
                    SizedBox(height: context.h(6)),
                    Text(
                      'auth.welcomeBackSubtitle'.tr(),
                      style: AppTextStyles.regular14(context),
                    ),
                    SizedBox(height: context.h(24)),
                    const SignInForm(),
                    SizedBox(height: context.h(24)),
                    const OrDivider(),
                    SizedBox(height: context.h(24)),
                    const GoogleSignInButton(),
                    const Spacer(),
                    const Center(child: SignInFooter()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
