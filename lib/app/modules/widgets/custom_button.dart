import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/context_extensions.dart';

class CustomButton extends StatefulWidget {
  final String? title;
  final String? fontFamily;

  final double? borderRadius;
  final Widget? child;
  final double? textPadding;
  final EdgeInsetsGeometry? customPadding;
  final bool? isLoading;
  final double? width;
  final double? loaderWidth;
  final double? loaderHeight;
  final double? height;
  final VoidCallback? onTap;
  final Color? backGroundColor;
  final Gradient? bgGradientColor;
  final Color? loaderColor;
  final Color? borderColor;
  final Color? textColor;
  final double? textSize;
  final FontWeight? textFontWeight;

  final double? borderWidth;
  final TextStyle? titleStyle;

  final List<BoxShadow>? boxShadow;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final TextStyle? testStyle;

  final EdgeInsetsGeometry? margin;

  const CustomButton({
    super.key,
    this.title,
    this.onTap,
    this.backGroundColor,
    this.bgGradientColor,
    this.titleStyle,
    this.textColor,
    this.fontFamily,
    this.child,
    this.textFontWeight,
    this.borderColor,
    this.borderWidth,
    this.loaderWidth,
    this.loaderHeight,
    this.isLoading,
    this.borderRadius,
    this.loaderColor,
    this.width,
    this.height,
    this.textPadding,
    this.customPadding,
    this.boxShadow,
    this.textSize,
    this.margin,
    this.testStyle,
    this.prefixWidget,
    this.suffixWidget,
  });

  @override
  State<CustomButton> createState() => CustomButtonState();
}

class CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: null,
      onTap: (widget.isLoading ?? false) ? null : widget.onTap,
      child: Container(
        width: widget.width ?? context.width,
        height: widget.height ?? 50,
        margin: widget.margin,
        decoration: BoxDecoration(
          color: widget.backGroundColor ?? AppColors.yellowFDC700,
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 12.0),
          border: Border.all(
            color: widget.borderColor ?? AppColors.transparent,
            width: widget.borderWidth ?? 0,
          ),
        ),
        child:
            // (widget.isLoading ?? false)
            //     ? SizedBox(
            //         child: SpinKitThreeBounce(
            //           color: AppColors.white,
            //           size: context.width * 0.1,
            //         ),
            //       )
            //     :
            (widget.prefixWidget != null)
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  widget.prefixWidget!,
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: AppText(
                      text: (widget.title ?? "Button Text"),
                      textSize: widget.textSize ?? 18.spMin,
                      color: widget.textColor ?? AppColors.black,
                      fontFamily:
                          widget.fontFamily ?? AppStrings.fontFamilySFPro,
                      fontWeight: widget.textFontWeight ?? FontWeight.w700,

                      // style:
                      //     widget.testStyle ??
                      //     AppTextStyle(
                      //       fontSize: 18.spMin,
                      //       color: widget.textColor ?? AppColors.white,
                      //       fontWeight: FontWeight.w700,
                      //       fontFamily: AppStrings.fontFamilySFPro,
                      //     ),
                      //     widget.titleStyle ??
                      // TextStyle(
                      //   fontSize: 18.spMin,
                      //   color: widget.textColor ?? AppColors.white,
                      //   fontWeight: FontWeight.w700,
                      //   fontFamily: AppStrings.fontFamilySFPro,
                      // ),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              )
            : (widget.suffixWidget != null)
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: AppText(
                      text: (widget.title ?? "Button Text"),
                      textSize: widget.textSize ?? 18.spMin,
                      color: widget.textColor ?? AppColors.black,
                      fontFamily:
                          widget.fontFamily ?? AppStrings.fontFamilySFPro,
                      fontWeight: widget.textFontWeight ?? FontWeight.w700,
                    ),
                  ),
                  widget.suffixWidget!,
                ],
              )
            : Padding(
                padding:
                    widget.customPadding ??
                    EdgeInsets.all(widget.textPadding ?? 0),
                child: Center(
                  child: AppText(
                    text: (widget.title ?? "Button Text"),
                    textSize: widget.textSize ?? 18.spMin,
                    color: widget.textColor ?? AppColors.black,
                    fontFamily: widget.fontFamily ?? AppStrings.fontFamilySFPro,
                    textAlign: TextAlign.center,

                    fontWeight: widget.textFontWeight ?? FontWeight.w700,
                  ),
                ),
              ),
      ),
    );
  }
}
