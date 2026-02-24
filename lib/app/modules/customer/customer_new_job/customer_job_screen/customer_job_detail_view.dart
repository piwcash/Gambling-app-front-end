import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/common_back_app_bar.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../widgets/custom_range_slider.dart';
import '../customer_new_job_controller.dart';


class CustomerJobDetailView extends GetView<CustomerNewJobController> {
  const CustomerJobDetailView({super.key});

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
              alignment: Alignment.center,
              child: AppAssets.iconsJobDetailStrip.svg(
                width: context.width * .75,
              ),
            ),
            yHeight(20.h),
            AppText(
              text: AppStrings.jobDetail,
              textSize: 20.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w500,
            ),
            yHeight(4.spMin),
            AppText(
              text: AppStrings.jobInfo,
              textSize: 14.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.blue4A5565,
            ),
            yHeight(15.spMin),

            // Description
            CustomTitleTextfieldWidget(
              controller: controller.descriptionController,
              title: "${AppStrings.description} *",
              hintText: AppStrings.jobDetailDescription,
              maxLines: 3,
            ),

            // Location
            CustomTitleTextfieldWidget(
              controller: controller.locationController,
              title: "${AppStrings.location} * ",
              hintText: AppStrings.enterLocation,
            ),

            // Amount
            AppText(
              text: AppStrings.amount,
              textSize: 16.spMin,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
            yHeight(10.h),

            // Range Slider with controller binding
            Obx(() => CustomRangeSlider(
              min: controller.minLimit,
              max: controller.maxLimit,
              initialValues: controller.amountRange.value,
              divisions: 100,
              onChanged: (RangeValues values) {
                controller.updateAmountRange(values);
              },
            )),
            yHeight(10.h),

            // Min - Max
            Row(
              children: [
                Expanded(
                  child: CustomTitleTextfieldWidget(
                    controller: controller.minAmountController,
                    title: AppStrings.min,
                    hintText: "\$0.00",
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    onChanged: (value) {
                      controller.updateMinAmount(value);
                    },
                  ),
                ),
                xWidth(10.w),
                Expanded(
                  child: CustomTitleTextfieldWidget(
                    controller: controller.maxAmountController,
                    title: AppStrings.max,
                    hintText: "\$0.00",
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    onChanged: (value) {
                      controller.updateMaxAmount(value);
                    },
                  ),
                ),
              ],
            ),

            // Deadline / Timeline
            CustomTitleTextfieldWidget(
              controller: TextEditingController(),
              title: AppStrings.deadline,
              hintText: AppStrings.pickDeadline,
            ),

            // Upload image
            AppText(
              text: AppStrings.uploadImage,
              textSize: 16.spMin,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
            AppAssets.iconsDragDrop.svg(),
            yHeight(5.h),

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
                    onTap: () => Get.back(),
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
                    title: AppStrings.next,
                    onTap: () {
                      if (controller.createProjectValid()) {
                        Get.toNamed(Routes.CUSTOMER_REVIEW_AND_SUBMIT);
                      }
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