import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class CommonOtpField extends StatefulWidget {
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
  State<CommonOtpField> createState() => _CommonOtpFieldState();
}

class _CommonOtpFieldState extends State<CommonOtpField> {
  late PinInputController _pinController;

  @override
  void initState() {
    super.initState();
    _pinController = PinInputController(textController: widget.controller);
  }

  @override
  void didUpdateWidget(covariant CommonOtpField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _pinController.dispose();
      _pinController = PinInputController(textController: widget.controller);
    }
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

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
            (availableWidth / widget.length) - (outerHorizontalPadding * 2);
        final fieldWidth = calculatedFieldWidth.clamp(1.0, maxFieldWidth);

        return MaterialPinField(
          pinController: _pinController,
          length: widget.length,
          autoFocus: widget.autoFocus,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          enableHapticFeedback: false,
          autoDismissKeyboard: false,
          mainAxisAlignment: MainAxisAlignment.center,
          theme: MaterialPinTheme(
            shape: MaterialPinShape.outlined,
            borderRadius: BorderRadius.circular(15.r),
            cellSize: Size(fieldWidth.toDouble(), 42.h),
            spacing: outerHorizontalPadding * 2,
            borderWidth: 1.2.w,
            focusedBorderWidth: 1.2.w,
            borderColor: AppColors.white.withValues(alpha: 0.12),
            focusedBorderColor: AppColors.amaranth,
            filledBorderColor: AppColors.amaranth,
            completeBorderColor: AppColors.amaranth,
            fillColor: AppColors.backgroundColor,
            focusedFillColor: AppColors.backgroundColor,
            filledFillColor: AppColors.backgroundColor,
            completeFillColor: AppColors.backgroundColor,
            cursorColor: AppColors.white,
            cursorHeight: 18.h,
            entryAnimation: MaterialPinAnimation.none,
            textStyle: TextStyle(
              color: AppColors.white,
              fontFamily: AppStrings.fontFamilyManrope,
              fontSize: 20.spMin,
              fontWeight: FontWeight.w500,
            ),
          ),
          onChanged: widget.onChanged ?? (_) {},
          onCompleted: widget.onCompleted,
        );
      },
    );
  }
}
