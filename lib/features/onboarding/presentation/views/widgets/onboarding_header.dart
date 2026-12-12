import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';
import 'package:podora/core/widgets/app_logo.dart';
import 'package:podora/core/widgets/custom_back_button.dart';

class OnboardingHeader extends StatelessWidget {
  final int _pageNumber;
  final VoidCallback _onBack;
  final VoidCallback _onSkip;

  const new({super.key, required this._pageNumber, required this._onBack, required this._onSkip});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _pageNumber == 0 ? const AppLogo() : CustomBackButton(onPressed: _onBack),
        const Spacer(),
        TextButton(
          onPressed: _onSkip,
          child: Text(
            'onboarding.skip'.tr(),
            style: AppTextStyles.semiBold14(context)
                .copyWith(color: context.secondaryTextColor),
          ),
        ),
      ],
    );
  }
}
