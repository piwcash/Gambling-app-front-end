import 'dart:io';

import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:intl/intl.dart';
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

            // Location (Google Places dropdown)
            AppText(
              text: "${AppStrings.location} *",
              textSize: 16.spMin,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              color: AppColors.blue101828,
            ),
            yHeight(8.h),

            SizedBox(
              height: 38.h,
              child: GooglePlaceAutoCompleteTextField(
                textEditingController: controller.locationController,
                googleAPIKey: "AIzaSyBO9HMDdLVQ1C2_0laUk2VMyeZvd39XFmw",
                boxDecoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.greyD1D5DC, width: 1),
                ),

                inputDecoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 12.h,
                    horizontal: 12.w,
                  ),
                  hintText: AppStrings.enterLocation,
                  hintStyle: TextStyle(
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    fontSize: 14.spMin,
                    color: AppColors.blue4A5565,
                  ),
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  border: InputBorder.none,
                ),

                textStyle: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.spMin,
                  color: AppColors.blue101828,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                ),

                // If your package supports it, keep it true to also fetch lat/long
                isLatLngRequired: true,
                getPlaceDetailWithLatLng: (Prediction prediction) {
                  controller.getPlaceDetailWithLatLng(prediction);
                },
                itemClick: (Prediction prediction) {
                  controller.locationController.text =
                      prediction.description ?? "";
                  controller.locationController.selection =
                      TextSelection.fromPosition(
                        TextPosition(
                          offset: controller.locationController.text.length,
                        ),
                      );
                },

                itemBuilder: (context, index, Prediction prediction) {
                  return Container(
                    padding: EdgeInsets.all(10.w),
                    child: Row(
                      children: [
                        Icon(Icons.location_on, color: AppColors.yellowFDC700),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: AppText(
                            text: prediction.description ?? "",
                            textSize: 14.spMin,
                            fontWeight: FontWeight.w400,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            color: AppColors.blue101828,
                          ),
                        ),
                      ],
                    ),
                  );
                },

                seperatedBuilder: const Divider(height: 1),
                isCrossBtnShown: false,
                containerHorizontalPadding: 6,
                keyboardType: TextInputType.text,
              ),
            ),
            yHeight(12.h),

            // Amount
            AppText(
              text: AppStrings.amount,
              textSize: 16.spMin,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
            yHeight(10.h),

            // Range Slider with controller binding
            Obx(
              () => CustomRangeSlider(
                min: controller.minLimit,
                max: controller.maxLimit,
                initialValues: controller.amountRange.value,
                divisions: 100,
                onChanged: (RangeValues values) {
                  controller.updateAmountRange(values);
                },
              ),
            ),
            yHeight(10.h),

            // Min - Max
            Row(
              children: [
                Expanded(
                  child: CustomTitleTextfieldWidget(
                    controller: controller.minAmountController,
                    title: AppStrings.min,
                    hintText: "\$100.00",
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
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
                    hintText: "\$1000.00",
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: (value) {
                      controller.updateMaxAmount(value);
                    },
                  ),
                ),
              ],
            ),

            // Deadline / Timeline
            CustomTitleTextfieldWidget(
              controller: controller.deadline,
              title: AppStrings.deadline,
              hintText: AppStrings.pickDeadline,
              readOnly: true,
              onTapOnTextfield: () async {
                FocusScope.of(context).unfocus();
                final selectedDate = await showCustomDatePicker(
                  context,
                  false,
                  initialDate: DateTime.now(),
                );
                if (selectedDate != null) {
                  controller.deadline.text = DateFormat(
                    'MM-dd-yyyy',
                  ).format(selectedDate);
                }
              },
            ),

            // Upload image
            AppText(
              text: AppStrings.uploadImage,
              textSize: 16.spMin,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
            Obx(() {
              return GestureDetector(
                onTap: () => controller.cameraHelper.openImagePicker(
                  fileType: 'uploadFile',
                ),
                child: (controller.uplodaFile.isEmpty)
                    ? AppAssets.iconsDragDrop.svg()
                    : ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(12),
                        child: Image.file(
                          File(controller.uplodaFile.value),
                          fit: BoxFit.cover,
                          height: 110.h,
                          width: double.infinity,
                        ),
                      ).paddingSymmetric(vertical: 10),
              );
            }),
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
