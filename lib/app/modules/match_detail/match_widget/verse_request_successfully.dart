import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class VerseRequestSuccessfully extends StatelessWidget {
  const VerseRequestSuccessfully({super.key, required this.opponentPhone});

  final String opponentPhone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: ExcludeSemantics(
                child: AppAssets.imagesCelerbrate.png(
                  fit: BoxFit.contain,
                  width: MediaQuery.sizeOf(context).width,
                ),
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 31.w),
                child: Column(
                  children: [
                    SizedBox(height: constraints.maxHeight * .30),
                    AppAssets.iconsStarTick.svg(width: 75.w, height: 75.w),
                    SizedBox(height: 15.h),
                    AppText(
                      text: 'Versus Request Sent!',
                      color: AppColors.whiteFCFDFD,
                      textSize: 24.spMin,
                      fontWeight: FontWeight.w700,
                      textAlign: TextAlign.center,
                      fontFamily: AppStrings.fontFamilyManrope,
                    ),
                    SizedBox(height: 5.h),
                    AppText(
                      text: 'We have sent a match request to',
                      color: AppColors.grey929292,
                      textSize: 16.spMin,
                      textAlign: TextAlign.center,
                      fontFamily: AppStrings.fontFamilyManrope,
                    ),
                    SizedBox(height: 4.h),
                    AppText(
                      text: opponentPhone,
                      color: AppColors.whiteFCFDFD,
                      textSize: 16.spMin,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.center,
                      fontFamily: AppStrings.fontFamilyManrope,
                    ),
                    SizedBox(height: 15.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 18.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.black0D1114,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: AppColors.white.withValues(alpha: .08),
                        ),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 16.w,
                            height: 16.w,
                            child: MediaQuery.disableAnimationsOf(context)
                                ? Icon(
                                    Icons.schedule,
                                    size: 16.w,
                                    color: AppColors.whiteFCFDFD,
                                  )
                                : const CircularProgressIndicator(
                                    strokeWidth: 1.2,
                                    color: AppColors.whiteFCFDFD,
                                    backgroundColor: AppColors.grey676D73,
                                  ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: AppText(
                              text: 'Waiting For Opponent To Accept...',
                              color: AppColors.whiteFCFDFD,
                              textSize: 14.spMin,
                              fontFamily: AppStrings.fontFamilyManrope,
                              fontWeight: FontWeight.w600,
                              maxlines: 2,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          CommonButton(
                            title: "Back",
                            height: 27.h,
                            width: 70.w,
                            onPressed: () => Navigator.of(context).popUntil(
                              ModalRoute.withName(Routes.MATCH_DETAIL),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
