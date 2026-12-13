import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';

class SignInFooter extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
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
          ),
        ],
      ),
      textAlign: .center,
    );
  }
}
