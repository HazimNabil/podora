import 'package:easy_localization/easy_localization.dart';

abstract final class FormValidators {
  static String? fullName(String? value) {
    final fullName = value?.trim() ?? '';
    if (fullName.isEmpty) {
      return 'auth.validation.fullNameRequired'.tr();
    }
    return null;
  }

  static String? email(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'auth.validation.emailRequired'.tr();
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'auth.validation.emailInvalid'.tr();
    }
    return null;
  }

  static String? password(String? value) {
    if (value?.isEmpty ?? true) {
      return 'auth.validation.passwordRequired'.tr();
    }
    return null;
  }

  static String? newPassword(String? value) {
    if (value?.isEmpty ?? true) {
      return 'auth.validation.passwordRequired'.tr();
    }
    if (value!.length < 8) {
      return 'auth.validation.passwordTooShort'.tr();
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value?.isEmpty ?? true) {
      return 'auth.validation.confirmPasswordRequired'.tr();
    }
    if (value != password) {
      return 'auth.validation.passwordsDoNotMatch'.tr();
    }
    return null;
  }
}
