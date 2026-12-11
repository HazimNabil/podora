// DO NOT EDIT. This is code generated via package:easy_localization/generate.dart

// ignore_for_file: prefer_single_quotes, avoid_renaming_method_parameters, constant_identifier_names

import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader {
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String, dynamic> _ar = {
    "app": {"name": "بودورا"},
    "onboarding": {
      "skip": "تخطي",
      "next": "التالي",
      "getStarted": "ابدأ الآن",
      "stepBadge": "الخطوة {step} من {total}",
      "step1": {
        "title": "تابع فضولك",
        "subtitle": "تعرّف على أصوات جديدة في الثقافة والعافية والتقنية.\nمنظور جديد لكل نوع من الأيام.",
      },
      "step2": {
        "title": "احتفظ بالحكاية الجيدة قريبًا منك",
        "subtitle": "احفظ الحلقات التي تثير فضولك.\nنزهتك التالية أو استراحة قهوتك مضمونة.",
      },
      "step3": {
        "title": "حكايات رائعة. في كل مكان.",
        "subtitle":
            "نزّل مفضلاتك وانطلق.\nاستمع دون اتصال، بالإيقاع الذي يناسبك.",
      },
    },
  };
  static const Map<String, dynamic> _en = {
    "app": {"name": "Podora"},
    "onboarding": {
      "skip": "Skip",
      "next": "Next",
      "getStarted": "Get Started",
      "stepBadge": "Step {step} of {total}",
      "step1": {
        "title": "Follow your curiosity",
        "subtitle": "Meet fresh voices in culture, wellbeing, and tech.\nA new perspective for every kind of day.",
      },
      "step2": {
        "title": "Keep a good story close",
        "subtitle": "Save the episodes that spark your curiosity.\nYour next walk or coffee break is covered.",
      },
      "step3": {
        "title": "Great stories. Any signal.",
        "subtitle": "Download your favorites and head out.\nListen offline, at a pace that feels like you.",
      },
    },
  };
  static const Map<String, Map<String, dynamic>> mapLocales = {
    "ar": _ar,
    "en": _en,
  };
}
