import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final String? icon;

  const new({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: FilledButton.icon(
        onPressed: onPressed,
        label: Text(
          text,
          style: AppTextStyles.semiBold14(context)
              .copyWith(color: context.onPrimaryColor),
        ),
        icon: icon != null
            ? SvgPicture.asset(
                icon!,
                colorFilter: .mode(context.onPrimaryColor, .srcIn),
                height: 11,
                width: 11,
              )
            : null,
        iconAlignment: .end,
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: .circular(48)),
        ),
      ),
    );
  }
}
