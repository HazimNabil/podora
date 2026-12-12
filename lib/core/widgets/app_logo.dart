import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/constants/app_assets.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';

class AppLogo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      spacing: 8,
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: context.primaryColor,
          child: SvgPicture.asset(
            AppAssets.logo,
            colorFilter: .mode(context.onPrimaryColor, .srcIn),
          ),
        ),
        Text(
          'app.name'.tr(),
          style: AppTextStyles.semiBold20(context),
        ),
      ],
    );
  }
}
