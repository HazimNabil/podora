import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/constants/app_assets.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';

class CustomTextField extends HookWidget {
  final String hintText;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final int maxLines;
  final bool enabled;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
    this.isPassword = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.maxLines = 1,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final isPasswordVisible = useState(false);
    final border = OutlineInputBorder(
      borderRadius: .circular(context.r(8)),
      borderSide: BorderSide(color: context.borderColor),
    );

    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: isPassword && !isPasswordVisible.value,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      maxLines: maxLines,
      enabled: enabled,
      cursorColor: context.primaryColor,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyles.regular14(context),
        filled: true,
        fillColor: context.cardColor,
        contentPadding: .symmetric(
          horizontal: context.w(17),
          vertical: context.h(14),
        ),
        border: border,
        enabledBorder: border,
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(context.r(8)),
          borderSide: BorderSide(color: context.primaryColor),
        ),
        suffixIcon: isPassword
            ? IconButton(
                onPressed: () =>
                    isPasswordVisible.value = !isPasswordVisible.value,
                padding: EdgeInsets.zero,
                constraints: .tightFor(
                  width: context.sp(24),
                  height: context.sp(24),
                ),
                icon: SvgPicture.asset(
                  AppAssets.visibility,
                  width: context.sp(18),
                  height: context.sp(18),
                  colorFilter: .mode(
                    isPasswordVisible.value
                        ? context.primaryColor
                        : context.secondaryTextColor,
                    .srcIn,
                  ),
                ),
              )
            : null,
        suffixIconConstraints: BoxConstraints(
          minWidth: 0,
          minHeight: 0,
          maxWidth: context.sp(32),
          maxHeight: context.sp(32),
        ),
      ),
    );
  }
}
