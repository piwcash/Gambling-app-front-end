import 'dart:io';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/customer_new_job/customer_new_job_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerReviewAndSubmitView extends GetView<CustomerNewJobController> {
  const CustomerReviewAndSubmitView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.postNewJob),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: AlignmentGeometry.center,
              child: AppAssets.iconsReviewSubmitStrip.svg(
                width: context.width * .75,
              ),
            ),
            yHeight(20.h),
            AppText(
              text: AppStrings.reviewYourJob,
              textSize: 20.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w500,
            ),
            yHeight(4.h),
            AppText(
              text: AppStrings.submitJob,
              textSize: 14.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.blue4A5565,
            ),
            yHeight(20.h),
            // Basic information
            CommonMaterialCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AppText(
                        text: AppStrings.basicInfo,
                        textSize: 16.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                      ),
                      GestureDetector(
                        onTap: () => Get.toNamed(Routes.CUSTOMER_NEW_JOB),
                        child: AppAssets.iconsFullEdit.svg(),
                      ),
                    ],
                  ),
                  yHeight(10.h),
                  AppText(
                    text: AppStrings.jobtitle,
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey62748E,
                  ),
                  yHeight(4.h),
                  AppText(
                    text: controller.titleController.text,
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w500,
                  ),
                  yHeight(10.h),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: AppStrings.category,
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey62748E,
                          ),
                          yHeight(4.h),
                          AppText(
                            text: controller.categoryController.text,
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                      xWidth(25.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: AppStrings.subCategories,
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey62748E,
                          ),
                          yHeight(4.h),
                          AppText(
                            text: controller.subCategoryController.text,
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            yHeight(15.h),
            // Job details
            CommonMaterialCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AppText(
                        text: AppStrings.jobDetail,
                        textSize: 16.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                      ),
                      GestureDetector(
                        onTap: () => Get.toNamed(Routes.CUSTOMER_JOB_DETAIL),
                        child: AppAssets.iconsFullEdit.svg(),
                      ),
                    ],
                  ),
                  yHeight(10.h),
                  AppText(
                    text: AppStrings.description,
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey62748E,
                  ),
                  yHeight(4.h),
                  AppText(
                    text: controller.descriptionController.text,
                    textSize: 14.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    lineHeight: 1.2,
                  ),
                  yHeight(10.h),
                  AppText(
                    text: AppStrings.location,
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey62748E,
                  ),
                  yHeight(4.h),
                  AppText(
                    text: controller.locationController.text,
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w500,
                  ),
                  yHeight(10.h),
                  // Budget info
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: AppStrings.budget,
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey62748E,
                          ),
                          yHeight(4.h),
                          AppText(
                            text:
                                "${controller.minAmountController.text} - ${controller.maxAmountController.text}",
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                      xWidth(25.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: AppStrings.deadlined,
                              textSize: 16.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey62748E,
                            ),
                            yHeight(4.h),
                            AppText(
                              text: dateMonthFormat(controller.deadline.text),
                              textSize: 16.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  yHeight(15.h),
                  AppText(
                    text: "${AppStrings.uploadedImage} (1)",
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey62748E,
                  ),
                  yHeight(10.h),
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(12),
                    child: Image.file(
                      File(controller.uplodaFile.value),
                      fit: BoxFit.cover,
                      width: context.width,
                      height: context.height * .2,
                    ),
                  ),
                ],
              ),
            ),

            yHeight(20.h),
            // Next
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CustomButton(
                    title: AppStrings.back,
                    backGroundColor: AppColors.white,
                    borderRadius: 12,
                    borderWidth: 1,
                    textSize: 16.spMin,
                    textFontWeight: FontWeight.w500,
                    borderColor: AppColors.greyD1D5DC,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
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
                    title: AppStrings.submitJobs,
                    onTap: () {
                      controller.createProjectCall();
                      //  onTap: () => Get.toNamed(Routes.CUSTOMER_POST_SUCCESS),
                    },
                  ),
                ),
              ],
            ),
            yHeight(10.h),
          ],
        ).paddingSymmetric(horizontal: 18, vertical: 10),
      ),
    );
  }
}
