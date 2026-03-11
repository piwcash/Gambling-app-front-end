import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';

class CustomStepperIndicator extends StatelessWidget {
  final int currentStep;
  final List<String> stepLabels;

  const CustomStepperIndicator({
    super.key,
    required this.currentStep,
    required this.stepLabels,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Row for circles and lines
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(stepLabels.length * 2 - 1, (index) {
              // Even indices are circles, odd indices are lines
              if (index.isEven) {
                // This is a circle
                final stepIndex = index ~/ 2;
                final isActive = stepIndex == currentStep;
                final isCompleted = stepIndex < currentStep;
                // ignore: unused_local_variable
                final isPending = stepIndex > currentStep;

                return Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive || isCompleted
                        ? AppColors.greyD08700
                        : AppColors.white,
                    border: Border.all(
                      color: isActive || isCompleted
                          ? AppColors.greyD08700
                          : AppColors.grey99A1AF,
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: isCompleted
                        ? Icon(Icons.check, color: AppColors.white, size: 20.sp)
                        : AppText(
                            text: '${stepIndex + 1}',
                            textSize: 20.spMin,
                            fontWeight: FontWeight.w500,
                            color: isActive || isCompleted
                                ? AppColors.white
                                : AppColors.grey99A1AF,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                          ),
                  ),
                );
              } else {
                // This is a connecting line
                final lineIndex = index ~/ 2;
                final isLineYellow = lineIndex < currentStep;

                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Container(
                    width: 60.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: isLineYellow
                          ? AppColors.greyD08700
                          : AppColors.greyE5E7EB,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }
            }),
          ),

          SizedBox(height: 8.h),

          // Row for labels
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(stepLabels.length, (index) {
              final isActive = index == currentStep;
              final isCompleted = index < currentStep;

              // Give more width to the last label for "Review & Submit"
              final totalWidth = index < stepLabels.length - 1 ? 110.w : 100.w;
              final textWidth = index < stepLabels.length - 1 ? 90.w : 100.w;

              return Container(
                width: totalWidth,
                alignment: index < stepLabels.length - 1
                    ? Alignment.centerLeft
                    : Alignment.center,
                child: SizedBox(
                  width: textWidth,
                  child: AppText(
                    text: stepLabels[index],
                    textSize: 12.spMin,
                    fontWeight: FontWeight.w500,
                    color: isActive || isCompleted
                        ? AppColors.blue030712
                        : AppColors.grey6A7282,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
