import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// import '../../../generated/colors.gen.dart';
// import '../../../generated/fonts.gen.dart';
import '../../../generated/colors.gen.dart';
import '../../../generated/fonts.gen.dart';
import 'text_theme_factory.dart';

abstract class BaseTextThemeFactory extends TextThemeFactory {
  @override
  TextTheme create() {
    return TextTheme(
      displayLarge: displayLarge,
      displayMedium: displayMedium,
      displaySmall: displaySmall,

      headlineLarge: headlineLarge,
      headlineMedium: headlineMedium,
      headlineSmall: headlineSmall,

      titleLarge: titleLarge,
      titleMedium: titleMedium,
      titleSmall: titleSmall,

      bodyLarge: bodyLarge,
      bodyMedium: bodyMedium,
      bodySmall: bodySmall,

      labelLarge: labelLarge,
      labelMedium: labelMedium,
      labelSmall: labelSmall,
    );
  }

  @override
  TextStyle get extraLight => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w200,
    fontFamily: FontFamily.roboto,
    color: ColorName.black07,
  );

  @override
  TextStyle get light => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w300,
    fontFamily: FontFamily.roboto,
    color: ColorName.black07,
  );

  @override
  TextStyle get regular => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    fontFamily: FontFamily.roboto,
    color: ColorName.black07,
  );

  @override
  TextStyle get semiBold => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: FontFamily.roboto,
    color: ColorName.black07,
  );

  @override
  TextStyle get bold => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    fontFamily: FontFamily.roboto,
    color: ColorName.black07,
  );

  @override
  TextStyle get extraBold => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    fontFamily: FontFamily.roboto,
    color: ColorName.black07,
  );

  @override
  TextStyle get displayLarge => bold;
  @override
  TextStyle get displayMedium => semiBold.copyWith(fontSize: 16.sp);
  @override
  TextStyle get displaySmall =>
      semiBold.copyWith(fontSize: 14.sp, fontWeight: FontWeight.w400);

  @override
  TextStyle get headlineLarge => extraBold;
  @override
  TextStyle get headlineMedium => bold;
  @override
  TextStyle get headlineSmall => semiBold.copyWith(fontSize: 18.sp);

  @override
  TextStyle get titleLarge => bold;
  @override
  TextStyle get titleMedium => bold;
  @override
  TextStyle get titleSmall => bold;

  @override
  TextStyle get bodyLarge => bold;
  @override
  TextStyle get bodyMedium => bold;
  @override
  TextStyle get bodySmall => semiBold.copyWith(fontSize: 18.sp);
  @override
  TextStyle get labelLarge => bold;
  @override
  TextStyle get labelMedium => semiBold.copyWith(fontSize: 18.sp);
  @override
  TextStyle get labelSmall => bold;
}
