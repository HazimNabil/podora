import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/theme/app_text_styles.dart';
import 'package:podora/core/utils/extensions.dart';
import 'package:podora/core/widgets/custom_text_field.dart';

class CustomLabeledTextField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final int maxLines;
  final bool enabled;
  final Widget? labelTrailing;

  const CustomLabeledTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.controller,
    this.validator,
    this.isPassword = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.maxLines = 1,
    this.enabled = true,
    this.labelTrailing,
  });

  @override
  Widget build(BuildContext context) {
    final labelStyle = AppTextStyles.semiBold12(context)
        .copyWith(color: context.primaryTextColor);
    final trailing = labelTrailing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (trailing == null)
          Text(label, style: labelStyle)
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: labelStyle),
              trailing,
            ],
          ),
        SizedBox(height: context.h(6)),
        CustomTextField(
          hintText: hintText,
          controller: controller,
          validator: validator,
          isPassword: isPassword,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          maxLines: maxLines,
          enabled: enabled,
        ),
      ],
    );
  }
}
