import 'dart:io';

import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/models/catergory_model.dart';
import 'package:capturepro/app/models/subcategory_model.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_dropdown_title_textfield.dart';
import 'package:capturepro/app/modules/widgets/custom_range_slider.dart';
import 'package:capturepro/app/modules/widgets/loaing__icons.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:intl/intl.dart';

import '../../widgets/custom_stepper_indicator.dart';
import 'customer_new_job_controller.dart';

class CustomerNewJobCombinedView extends GetView<CustomerNewJobController> {
  const CustomerNewJobCombinedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(
        title: AppStrings.postNewJob,
        onBack: () {
          if (controller.currentStep.value > 0) {
            controller.previousStep();
          } else {
            Get.back();
          }
        },
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Stepper Indicator
          Obx(
            () => CustomStepperIndicator(
              currentStep: controller.currentStep.value,
              stepLabels: [
                AppStrings.basicInfo,
                AppStrings.jobDetail,
                AppStrings.reviewSubmit,
              ],
            ),
          ),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              child: Obx(
                () => AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _buildStepContent(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent(BuildContext context) {
    switch (controller.currentStep.value) {
      case 0:
        return _buildBasicInfoStep(context);
      case 1:
        return _buildJobDetailStep(context);
      case 2:
        return _buildReviewSubmitStep(context);
      default:
        return _buildBasicInfoStep(context);
    }
  }

  // ============= STEP 1: Basic Info =============
  Widget _buildBasicInfoStep(BuildContext context) {
    return Form(
      key: controller.createProjectKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          yHeight(15.h),
          AppText(
            text: AppStrings.letsStartBasic,
            textSize: 20.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
          ),
          yHeight(4.spMin),
          AppText(
            text: AppStrings.tellUsWhatjob,
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w400,
            color: AppColors.blue4A5565,
          ),
          yHeight(15.spMin),

          // Job title
          CustomTitleTextfieldWidget(
            controller: controller.titleController,
            title: AppStrings.jobTitle,
            hintText: AppStrings.enterSubject,
          ),

          // Category Dropdown
          Obx(
            () => CustomDropdownTitleTextfield<CategoryData>(
              controller: controller.categoryController,
              title: AppStrings.categoryTag,
              hintText: AppStrings.enterSubject,
              suffixIcon: controller.isLoadingCategories.value
                  ? LoadingIcon()
                  : AppAssets.iconsArrowDown.svg(),
              readOnly: true,
              isDropdown: true,
              dropdownValue: controller.selectedCategory.value,
              dropdownItems: controller.categories.map((category) {
                return CustomDropdownItem<CategoryData>(
                  value: category,
                  label: category.categoryName ?? '',
                );
              }).toList(),
              onDropdownChanged: (CategoryData? newValue) {
                controller.selectCategory(newValue);
              },
            ),
          ),

          // Sub Category Dropdown
          Obx(() {
            final isCategorySelected =
                controller.selectedCategory.value != null;
            final isLoading = controller.isLoadingSubCategories.value;

            return Opacity(
              opacity: isCategorySelected ? 1.0 : 0.5,
              child: IgnorePointer(
                ignoring: !isCategorySelected || isLoading,
                child: CustomDropdownTitleTextfield<SubcategoryData>(
                  controller: controller.subCategoryController,
                  title: AppStrings.subCategoryTag,
                  hintText: isCategorySelected
                      ? AppStrings.enterSubject
                      : 'Select category first',
                  suffixIcon: isLoading
                      ? LoadingIcon()
                      : AppAssets.iconsArrowDown.svg(),
                  readOnly: true,
                  isDropdown: true,
                  dropdownValue: controller.selectedSubCategory.value,
                  dropdownItems: controller.subCategories.map((subCategory) {
                    return CustomDropdownItem<SubcategoryData>(
                      value: subCategory,
                      label: subCategory.subcategoryName ?? '',
                    );
                  }).toList(),
                  onDropdownChanged: (SubcategoryData? newValue) {
                    controller.selectSubCategory(newValue);
                  },
                ),
              ),
            );
          }),

          CustomTitleTextfieldWidget(
            controller: controller.startDateController,
            title: AppStrings.startDate,
            hintText: AppStrings.mmddyyyy,
            readOnly: true,
            onTapOnTextfield: () async {
              FocusScope.of(context).unfocus();
              final selectedDate = await showCustomDatePicker(
                context,
                false,
                initialDate: DateTime.now(),
              );
              if (selectedDate != null) {
                controller.startDateController.text = DateFormat(
                  'MM-dd-yyyy',
                ).format(selectedDate);
              }
            },
          ),

          // End Date
          CustomTitleTextfieldWidget(
            controller: controller.endDateController,
            title: AppStrings.endDate,
            hintText: AppStrings.mmddyyyy,
            readOnly: true,
            onTapOnTextfield: () async {
              FocusScope.of(context).unfocus();
              final selectedDate = await showCustomDatePicker(
                context,
                false,
                initialDate: DateTime.now(),
              );
              if (selectedDate != null) {
                controller.endDateController.text = DateFormat(
                  'MM-dd-yyyy',
                ).format(selectedDate);
              }
            },
          ),

          yHeight(20.spMin),

          CustomButton(
            backGroundColor: AppColors.yellowFDC700,
            borderRadius: 12,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            textFontWeight: FontWeight.w500,
            textSize: 16.spMin,
            title: AppStrings.next,
            onTap: () {
              if (controller.validateBasicInfo()) {
                controller.nextStep();
              }
            },
          ),
          yHeight(15.spMin),
        ],
      ).paddingSymmetric(horizontal: 18),
    );
  }

  // ============= STEP 2: Job Detail =============
  Widget _buildJobDetailStep(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
            isLatLngRequired: true,
            getPlaceDetailWithLatLng: (Prediction prediction) {
              controller.getPlaceDetailWithLatLng(prediction);
            },
            itemClick: (Prediction prediction) {
              controller.locationController.text = prediction.description ?? "";
              controller
                  .locationController
                  .selection = TextSelection.fromPosition(
                TextPosition(offset: controller.locationController.text.length),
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
                readOnly: true,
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
                hintText: "\$1000.00",
                readOnly: true,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                onChanged: (value) {
                  controller.updateMaxAmount(value);
                },
              ),
            ),
          ],
        ),

        // Deadline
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
            onTap: () =>
                controller.cameraHelper.openImagePicker(fileType: 'uploadFile'),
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

        // Buttons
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
                onTap: () => controller.previousStep(),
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
                    controller.nextStep();
                  }
                },
              ),
            ),
          ],
        ),
        yHeight(10.h),
      ],
    ).paddingSymmetric(horizontal: 18, vertical: 10);
  }

  // ============= STEP 3: Review & Submit =============
  Widget _buildReviewSubmitStep(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                    onTap: () => controller.goToStep(0),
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
                    onTap: () => controller.goToStep(1),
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

        // Buttons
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
                onTap: () => controller.previousStep(),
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
                },
              ),
            ),
          ],
        ),
        yHeight(10.h),
      ],
    ).paddingSymmetric(horizontal: 18, vertical: 10);
  }
}
