import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';

class OrDivider extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(height: context.h(1), color: context.borderColor),
        ),
        SizedBox(width: context.w(12)),
        Text('auth.or'.tr(), style: AppTextStyles.medium11(context)),
        SizedBox(width: context.w(12)),
        Expanded(
          child: Container(height: context.h(1), color: context.borderColor),
        ),
      ],
    );
  }
}
