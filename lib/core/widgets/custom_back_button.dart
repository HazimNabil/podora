import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/constants/app_assets.dart';
import 'package:podora/core/utils/extensions.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback onPressed;
  
  const CustomBackButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        shape: .circle,
        color: context.cardColor,
        border: .all(color: context.borderColor),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: SvgPicture.asset(
          context.locale.languageCode == 'ar'
              ? AppAssets.arrowForward
              : AppAssets.arrowBack,
          height: 18,
          width: 18,
          fit: .scaleDown,
          colorFilter: .mode(context.primaryTextColor, .srcIn),
        ),
      ),
    );
  }
}
