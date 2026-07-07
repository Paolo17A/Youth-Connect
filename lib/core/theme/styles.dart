import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:ywda/core/theme/colors.dart';

abstract final class AppTextStyles {
  static TextStyle get primaryWhiteBold20 => GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      );

  static TextStyle get primaryWhiteBold16 => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      );

  static TextStyle get navySemiBold16 => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryDark,
      );

  static TextStyle get navyBold18 => GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryDark,
      );

  static TextStyle get bodyBlackRegular14 => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.black,
      );

  static TextStyle get bodyBlackMedium16 => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
      );

  static TextStyle get bodyBlackBold16 => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.black,
      );

  static TextStyle get primaryBlueBold16 => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
      );

  static TextStyle get accentSatisfy24 => GoogleFonts.satisfy(
        fontSize: 24,
        color: AppColors.primaryDark,
      );

  static TextStyle get appBarTitle => GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.black,
      );

  static TextStyle poppins({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    TextDecoration? decoration,
    TextStyle? textStyle,
  }) {
    final base = textStyle ?? const TextStyle();
    return GoogleFonts.poppins(
      fontSize: fontSize ?? base.fontSize,
      fontWeight: fontWeight ?? base.fontWeight,
      color: color ?? base.color ?? AppColors.black,
      height: height ?? base.height,
      decoration: decoration ?? base.decoration,
    );
  }

  static TextStyle inter({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    TextDecoration? decoration,
    TextStyle? textStyle,
  }) {
    final base = textStyle ?? const TextStyle();
    return GoogleFonts.inter(
      fontSize: fontSize ?? base.fontSize,
      fontWeight: fontWeight ?? base.fontWeight,
      color: color ?? base.color ?? AppColors.black,
      height: height ?? base.height,
      decoration: decoration ?? base.decoration,
    );
  }

  static TextStyle satisfy({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  }) {
    final base = textStyle ?? const TextStyle();
    return GoogleFonts.satisfy(
      fontSize: fontSize ?? base.fontSize,
      fontWeight: fontWeight ?? base.fontWeight,
      color: color ?? base.color ?? AppColors.primaryDark,
    );
  }

  static TextStyle roboto({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  }) =>
      _googleStyle(GoogleFonts.roboto, fontSize, fontWeight, color, textStyle);

  static TextStyle notoSans({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  }) =>
      _googleStyle(GoogleFonts.notoSans, fontSize, fontWeight, color, textStyle);

  static TextStyle pontanoSans({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  }) =>
      _googleStyle(
        GoogleFonts.pontanoSans,
        fontSize,
        fontWeight,
        color,
        textStyle,
      );

  static TextStyle poly({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  }) =>
      _googleStyle(GoogleFonts.poly, fontSize, fontWeight, color, textStyle);

  static TextStyle inika({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  }) =>
      _googleStyle(GoogleFonts.inika, fontSize, fontWeight, color, textStyle);

  static TextStyle sarala({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  }) =>
      _googleStyle(GoogleFonts.sarala, fontSize, fontWeight, color, textStyle);

  static TextStyle notoSansBengali({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  }) =>
      _googleStyle(
        GoogleFonts.notoSansBengali,
        fontSize,
        fontWeight,
        color,
        textStyle,
      );

  static TextStyle novaScript({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  }) =>
      _googleStyle(
        GoogleFonts.novaScript,
        fontSize,
        fontWeight,
        color,
        textStyle,
      );

  static TextStyle notoSerif({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  }) =>
      _googleStyle(
        GoogleFonts.notoSerif,
        fontSize,
        fontWeight,
        color,
        textStyle,
      );

  static TextStyle _googleStyle(
    TextStyle Function({
      double? fontSize,
      FontWeight? fontWeight,
      Color? color,
      double? height,
      TextDecoration? decoration,
    }) fontFn,
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    TextStyle? textStyle,
  ) {
    final base = textStyle ?? const TextStyle();
    return fontFn(
      fontSize: fontSize ?? base.fontSize,
      fontWeight: fontWeight ?? base.fontWeight,
      color: color ?? base.color ?? AppColors.black,
    );
  }
}

extension TextStyleExtensions on TextStyle {
  TextStyle withStyle({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    double? height,
    TextDecoration? decoration,
  }) {
    return copyWith(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      height: height,
      decoration: decoration,
    );
  }
}
