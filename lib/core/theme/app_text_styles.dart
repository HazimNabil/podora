import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podora/core/utils/extensions.dart';

abstract final class AppTextStyles {
  static TextStyle bold36(BuildContext context) {
    return GoogleFonts.rubik(
      fontSize: context.sp(36),
      fontWeight: FontWeight.w700,
      height: 42 / 36,
      letterSpacing: -0.5,
      color: context.primaryTextColor,
    );
  }

  static TextStyle bold28(BuildContext context) {
    return GoogleFonts.rubik(
      fontSize: context.sp(28),
      fontWeight: FontWeight.w700,
      height: 34 / 28,
      letterSpacing: -0.25,
      color: context.primaryTextColor,
    );
  }

  static TextStyle semiBold24(BuildContext context) {
    return GoogleFonts.rubik(
      fontSize: context.sp(24),
      fontWeight: FontWeight.w600,
      height: 30 / 24,
      letterSpacing: -0.25,
      color: context.primaryTextColor,
    );
  }

  static TextStyle semiBold20(BuildContext context) {
    return GoogleFonts.rubik(
      fontSize: context.sp(20),
      fontWeight: FontWeight.w600,
      height: 26 / 20,
      letterSpacing: -0.15,
      color: context.primaryTextColor,
    );
  }

  static TextStyle semiBold18(BuildContext context) {
    return GoogleFonts.plusJakartaSans(
      fontSize: context.sp(18),
      fontWeight: FontWeight.w600,
      height: 24 / 18,
      color: context.primaryTextColor,
    );
  }

  static TextStyle semiBold15(BuildContext context) {
    return GoogleFonts.plusJakartaSans(
      fontSize: context.sp(15),
      fontWeight: FontWeight.w600,
      height: 20 / 15,
      color: context.primaryTextColor,
    );
  }

  static TextStyle regular15(BuildContext context) {
    return GoogleFonts.plusJakartaSans(
      fontSize: context.sp(15),
      fontWeight: FontWeight.w400,
      height: 22 / 15,
      color: context.primaryColor,
    );
  }

  static TextStyle regular14(BuildContext context) {
    return GoogleFonts.plusJakartaSans(
      fontSize: context.sp(14),
      fontWeight: FontWeight.w400,
      height: 20 / 14,
      color: context.secondaryTextColor,
    );
  }

  static TextStyle regular12(BuildContext context) {
    return GoogleFonts.plusJakartaSans(
      fontSize: context.sp(12),
      fontWeight: FontWeight.w400,
      height: 16 / 12,
      letterSpacing: 0.1,
      color: context.secondaryTextColor,
    );
  }

  static TextStyle semiBold14(BuildContext context) {
    return GoogleFonts.plusJakartaSans(
      fontSize: context.sp(14),
      fontWeight: FontWeight.w600,
      height: 18 / 14,
      letterSpacing: 0.1,
      color: context.primaryTextColor,
    );
  }

  static TextStyle semiBold12(BuildContext context) {
    return GoogleFonts.plusJakartaSans(
      fontSize: context.sp(12),
      fontWeight: FontWeight.w600,
      height: 16 / 12,
      letterSpacing: 0.2,
      color: context.secondaryTextColor,
    );
  }

  static TextStyle medium11(BuildContext context) {
    return GoogleFonts.plusJakartaSans(
      fontSize: context.sp(11),
      fontWeight: FontWeight.w500,
      height: 14 / 11,
      letterSpacing: 0.25,
      color: context.secondaryTextColor,
    );
  }

  static TextStyle monoMedium12(BuildContext context) {
    return GoogleFonts.splineSansMono(
      fontSize: context.sp(12),
      fontWeight: FontWeight.w500,
      height: 16 / 12,
      color: context.secondaryTextColor,
    );
  }
}
