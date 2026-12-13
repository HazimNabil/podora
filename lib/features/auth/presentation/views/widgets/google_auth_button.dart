import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/constants/app_assets.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';

class GoogleAuthButton extends StatelessWidget {
  final String _labelKey;

  const new({super.key, required this._labelKey});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          backgroundColor: context.surfaceLowColor,
          side: BorderSide(color: context.borderColor),
          shape: RoundedRectangleBorder(borderRadius: .circular(context.r(48))),
          padding: .symmetric(
            horizontal: context.w(25),
            vertical: context.h(13),
          ),
        ),
        child: Row(
          mainAxisAlignment: .center,
          spacing: context.w(10),
          children: [
            SvgPicture.asset(
              AppAssets.google,
              width: context.sp(18),
              height: context.sp(18),
            ),
            Flexible(
              child: Text(
                _labelKey.tr(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.semiBold14(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
