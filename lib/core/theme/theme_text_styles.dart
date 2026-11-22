import 'package:flutter/material.dart';

class ThemeTextStyles {
  ThemeTextStyles._();

  
  static const String fontFamilyHeading = 'Plus Jakarta Sans';
  static const String fontFamilyBody = 'Inter';
  static const String fontFamilyHeadingArabic = 'Cairo';
  static const String fontFamilyBodyArabic = 'Tajawal';


  static const String fontFamily = fontFamilyBody;
  static const String fontFamilyArabic = fontFamilyBodyArabic;

  static bool isArabic(Locale locale) => locale.languageCode == 'ar';


  static String fontFamilyFor(Locale locale) =>
      isArabic(locale) ? fontFamilyBodyArabic : fontFamilyBody;

  static String headingFamilyFor(Locale locale) =>
      isArabic(locale) ? fontFamilyHeadingArabic : fontFamilyHeading;


  
  static const TextStyle displayLarge = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: -0.8,
  );


  static const TextStyle displayLargeMobile = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: -0.48,
  );

  
  
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w700,
    height: 1.2667,
    letterSpacing: -0.45,
  );


  static const TextStyle headlineLargeMobile = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.3333,
    letterSpacing: -0.24,
  );


  static const TextStyle headlineMedium = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 1.2727,
    letterSpacing: -0.22,
  );


  static const TextStyle headlineSmall = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3333,
  );



  static const TextStyle titleLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.4444,
  );


  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.5,
  );


  static const TextStyle titleSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.4286,
  );

  

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );


  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.4286,
  );


  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.3333,
    letterSpacing: 0.12,
  );



  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.4286,
    letterSpacing: 0.14,
  );


  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.3333,
    letterSpacing: 0.24,
  );



  static const TextStyle labelSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.2727,
    letterSpacing: 0.44,
  );


  static const TextStyle metricNum = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 1.1538,
    letterSpacing: -0.52,
    fontFeatures: [FontFeature.tabularFigures()],
  );


  static TextStyle tabularFigures(TextStyle style) {
    return style.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
  }


  static String clinicalCase(String text, Locale locale) =>
      isArabic(locale) ? text : text.toUpperCase();


  static TextTheme buildTextTheme(
    Locale locale, {
    required Color primary,
    required Color secondary,
  }) {
    final ar = isArabic(locale);
    final heading = headingFamilyFor(locale);
    final body = fontFamilyFor(locale);

    TextStyle h(TextStyle s, Color c) =>
        _adapt(s, ar).copyWith(fontFamily: heading, color: c);
    TextStyle b(TextStyle s, Color c) =>
        _adapt(s, ar).copyWith(fontFamily: body, color: c);

    return TextTheme(
      displayLarge: h(displayLarge, primary),
      headlineLarge: h(headlineLarge, primary),
      headlineMedium: h(headlineMedium, primary),
      headlineSmall: h(headlineSmall, primary),
      titleLarge: h(titleLarge, primary),
      titleMedium: b(titleMedium, primary),
      titleSmall: b(titleSmall, primary),
      bodyLarge: b(bodyLarge, primary),
      bodyMedium: b(bodyMedium, primary),
      bodySmall: b(bodySmall, secondary),
      labelLarge: b(labelLarge, primary),
      labelMedium: b(labelMedium, secondary),
      labelSmall: b(labelSmall, secondary),
    );
  }


  static TextStyle _adapt(TextStyle s, bool arabic) {
    if (!arabic) return s;
    final size = s.fontSize ?? 14;
    final lineHeight = size * (s.height ?? 1.5);
    return s.copyWith(letterSpacing: 0, height: (lineHeight + 2) / size);
  }
}
