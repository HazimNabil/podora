import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';

class OnboardingPage extends StatelessWidget {
  final String _image;
  final int _pageNumber;

  const OnboardingPage({
    super.key,
    required this._image,
    required this._pageNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: .circular(16),
          child: Image.asset(_image, width: double.infinity),
        ),
        const SizedBox(height: 25),
        Container(
          padding: const .symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: context.secondaryContainerColor,
            borderRadius: .circular(48),
          ),
          child: Text(
            'onboarding.stepBadge'.tr(
              namedArgs: {'step': '${_pageNumber + 1}'},
            ),
            style: AppTextStyles.medium11(context)
                .copyWith(color: context.onSecondaryContainerColor),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'onboarding.step${_pageNumber + 1}.title'.tr(),
          style: AppTextStyles.bold28(context),
          textAlign: .center,
        ),
        const SizedBox(height: 10),
        Text(
          'onboarding.step${_pageNumber + 1}.subtitle'.tr(),
          style: AppTextStyles.regular14(context),
          textAlign: .center,
        ),
      ],
    );
  }
}
