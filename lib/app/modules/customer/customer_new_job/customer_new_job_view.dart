import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_dropdown_title_textfield.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../models/catergory_model.dart';
import '../../../models/subcategory_model.dart';
import '../../widgets/common_back_app_bar.dart';
import '../../widgets/loaing__icons.dart';
import 'customer_new_job_controller.dart';

class CustomerNewJobView extends GetView<CustomerNewJobController> {
  const CustomerNewJobView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.postNewJob),
      body: SingleChildScrollView(
        child: Form(
          key: controller.createProjectKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: AppAssets.iconsBasicInfoStrip.svg(
                  width: context.width * .75,
                ),
              ).paddingSymmetric(vertical: 10),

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

              /// Job title
              CustomTitleTextfieldWidget(
                controller: controller.titleController,
                title: AppStrings.jobTitle,
                hintText: AppStrings.enterSubject,
              ),

              /// Category Dropdown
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

              /// Sub Category Dropdown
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
                      dropdownItems: controller.subCategories.map((
                        subCategory,
                      ) {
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

              /// End Date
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
                      debugPrint("category => ${controller.categoryController.text}");
                      debugPrint("subcategory => ${controller.subCategoryController.text}");
                      debugPrint("title => ${controller.titleController.text}");

                      debugPrint("START DATE => ${controller.startDateController.text}");
                      debugPrint("END DATE => ${controller.endDateController.text}");

                      Get.toNamed(Routes.CUSTOMER_JOB_DETAIL);
                    }
                  }
              ),

              yHeight(15.spMin),
            ],
          ).paddingSymmetric(horizontal: 18),
        ),
      ),
    );
  }
}
