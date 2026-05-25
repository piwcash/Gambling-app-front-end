import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

enum AppTextStyle { title, medium, regular, small }

class AppText extends StatelessWidget {
  final String text;
  final dynamic color;
  final dynamic underlineColor;
  final AppTextStyle? style;
  final bool? underline;
  final bool? strikeThrough;
  final double? textSize;
  final bool? capitalise;
  final int? maxlines;
  final TextAlign? textAlign;
  final String? fontFamily;
  final FontWeight? fontWeight;
  final double? lineHeight;
  final FontStyle? fontStyle;
  final double? letterSpacing;
  final TextOverflow? overflow;
  final int? maxLength;

  const AppText({
    super.key,
    required this.text,
    this.color,
    this.style,
    this.maxlines,
    this.textAlign,
    this.underline = false,
    this.textSize,
    this.fontFamily,
    this.fontWeight,
    this.lineHeight,
    this.fontStyle,
    this.underlineColor,
    this.strikeThrough,
    this.capitalise,
    this.letterSpacing,
    this.overflow,
    int? fontSize,
    double? height,
    onClose,
    this.maxLength,
    int? maxLines,
  });

  @override
  Widget build(BuildContext context) {
    String displayText = capitalise != null && capitalise!
        ? text.toString().toUpperCase()
        : text.toString();

    bool shouldTruncate = maxLength != null && displayText.length > maxLength!;
    return Text(
      shouldTruncate
          ? '${displayText.substring(0, maxLength)}...'
          : displayText,

      maxLines: maxlines,
      overflow: maxlines != null ? TextOverflow.ellipsis : null,
      textAlign: textAlign,
      // 👇 THIS removes font padding
      textHeightBehavior: const TextHeightBehavior(
        applyHeightToFirstAscent: false,
        applyHeightToLastDescent: false,
      ),
      style: getStyle(color ?? AppColors.whiteFCFDFD, textSize ?? 16.spMin),
    );
  }

  TextStyle getStyle(Color color, double textSize) {
    return TextStyle(
      overflow: overflow,

      color: color,
      letterSpacing: letterSpacing,
      fontWeight: fontWeight ?? FontWeight.w500,
      fontSize: textSize,
      fontStyle: fontStyle ?? FontStyle.normal,
      height: lineHeight ?? 1.0,
      fontFamily: fontFamily ?? AppStrings.fontFamilyManrope,
      decorationColor: underlineColor ?? AppColors.black,
      decorationThickness: 1,
      decoration: strikeThrough == true
          ? TextDecoration.lineThrough
          : underline == true
          ? TextDecoration.underline
          : TextDecoration.none,
    );
  }
}
