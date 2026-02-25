import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerPostSuccessView extends StatelessWidget {
  const CustomerPostSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.postNewJob),
      body: Column(
        children: [
          Align(
            alignment: AlignmentGeometry.center,
            child: AppAssets.iconsJobPostSuccess.svg(
              width: context.width * .75,
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppAssets.iconsSuccess.svg(),
                yHeight(15.h),
                AppText(
                  text: AppStrings.yourJobSuccess,
                  textAlign: TextAlign.center,
                  textSize: 20.spMin,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  lineHeight: 1.2,
                ),
                yHeight(10.h),
                AppText(
                  text: AppStrings.dashboardText,
                  textAlign: TextAlign.center,
                  textSize: 14.spMin,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  lineHeight: 1.3,
                  color: AppColors.blue4A5565,
                ),
                yHeight(10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomButton(
                        title: AppStrings.postAnotherJob,
                        backGroundColor: AppColors.white,
                        borderRadius: 12,
                        borderWidth: 1,
                        textSize: 16.spMin,
                        textFontWeight: FontWeight.w500,
                        borderColor: AppColors.greyD1D5DC,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        onTap: () =>
                            Get.offAllNamed(Routes.CUSTOMER_BOTTOM_NAVBAR),
                      ),
                    ),
                    15.horizontalSpace,
                    Expanded(
                      child: CustomButton(
                        backGroundColor: AppColors.yellowFDC700,
                        borderRadius: 12,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        textFontWeight: FontWeight.w500,
                        textSize: 16.spMin,
                        title: AppStrings.viewDashboard,
                        onTap: () =>
                            Get.offAllNamed(Routes.CUSTOMER_BOTTOM_NAVBAR),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: 18),
    );
  }
}
