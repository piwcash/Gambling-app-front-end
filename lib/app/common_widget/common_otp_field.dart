import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class CommonOtpField extends StatelessWidget {
  final TextEditingController controller;
  final int length;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final bool autoFocus;

  const CommonOtpField({
    super.key,
    required this.controller,
    this.length = 4,
    this.onChanged,
    this.onCompleted,
    this.autoFocus = false,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final outerHorizontalPadding = 7.w;
        final maxFieldWidth = 70.w;
        final calculatedFieldWidth =
            (availableWidth / length) - (outerHorizontalPadding * 2);
        final fieldWidth = calculatedFieldWidth.clamp(1.0, maxFieldWidth);

        return PinCodeTextField(
          appContext: context,
          controller: controller,
          autoDisposeControllers: false,
          length: length,
          autoFocus: autoFocus,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          cursorColor: AppColors.white,
          cursorHeight: 18.h,
          animationType: AnimationType.none,
          enableActiveFill: true,
          mainAxisAlignment: MainAxisAlignment.center,

          pinTheme: PinTheme(
            shape: PinCodeFieldShape.box,
            borderRadius: BorderRadius.circular(15.r),
            fieldHeight: 42.h,
            fieldWidth: fieldWidth.toDouble(),
            fieldOuterPadding: EdgeInsets.symmetric(
              horizontal: outerHorizontalPadding,
            ),
            borderWidth: 1.2.w,
            activeColor: AppColors.amaranth,
            selectedColor: AppColors.amaranth,
            inactiveColor: AppColors.white.withValues(alpha: 0.12),
            activeFillColor: AppColors.backgroundColor,
            selectedFillColor: AppColors.backgroundColor,
            inactiveFillColor: AppColors.backgroundColor,
          ),
          textStyle: TextStyle(
            color: AppColors.white,
            fontFamily: AppStrings.fontFamilyManrope,
            fontSize: 20.spMin,
            fontWeight: FontWeight.w500,
          ),
          onChanged: onChanged ?? (_) {},
          onCompleted: onCompleted,
        );
      },
    );
  }
}
