import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_dropdown_title_textfield.dart';
import 'package:capturepro/app/modules/widgets/pro_profile_step_appbar_widget.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/catergory_model.dart';
import '../../../models/subcategory_model.dart';
import '../../widgets/loaing__icons.dart';
import '../../widgets/shimmer_dropdown.dart';
import 'pro_create_business_details_controller.dart';

class ProCreateBusinessDetailsView
    extends GetView<ProCreateBusinessDetailsController> {
  const ProCreateBusinessDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.white,
      appBar: ProfileStepAppBar(
        heading: AppStrings.businessDetails,
        currentStep: 2,
        subtitle: AppStrings.tellUsAboutYourBusiness,
        title: AppStrings.businessInformation,
        totalSteps: 5,
        onBack: () {
          Get.back();
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              //Business NAME
              CustomTitleTextfieldWidget(
                controller: controller.businessNameController,
                title: AppStrings.businessName,
                hintText: AppStrings.enterv,
              ),

              //ROLE
              CustomDropdownTitleTextfield(
                controller: controller.roleController,
                title: AppStrings.role,
                hintText: AppStrings.enterRole,
                suffixIcon: AppAssets.iconsArrowDown.svg(),
              ),

              //CATEGORY - Using CustomTitleTextfieldWidget with dropdown
              // Category Dropdown
              // ✅ Category Dropdown
              Obx(() =>
                  CustomDropdownTitleTextfield<CategoryData>(
                controller: controller.categoryController,
                title: AppStrings.category,
                hintText: AppStrings.enterCategory,
                    suffixIcon: controller.isLoadingCategories.value
                        ? LoadingIcon()
                        : AppAssets.iconsArrowDown.svg(),
                readOnly: true,
                    isDropdown: true,
                    dropdownValue: controller.selectedCategory.value,
                    dropdownItems: controller.categories.map((
                        CategoryData category) {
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


// ✅ Subcategory Dropdown
              Obx(() {
                final isCategorySelected = controller.selectedCategory.value !=
                    null;
                final isLoading = controller.isLoadingSubCategories.value;

                return Opacity(
                  opacity: isCategorySelected ? 1.0 : 0.5,
                  child: IgnorePointer(
                    ignoring: !isCategorySelected || isLoading,
                    child: CustomDropdownTitleTextfield<SubcategoryData>(
                      controller: controller.subCategoryController,
                      title: AppStrings.subCategory,
                      hintText: isCategorySelected
                          ? AppStrings.enterSubCategory
                          : 'Select category first',
                      suffixIcon: isLoading
                          ? LoadingIcon()
                          : AppAssets.iconsArrowDown.svg(),
                      readOnly: true,
                      isDropdown: true,
                      dropdownValue: controller.selectedSubCategory.value,
                      dropdownItems: controller.subCategories.map((
                          SubcategoryData subCategory) {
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
              //SERVICE AREA
              CustomTitleTextfieldWidget(
                controller: controller.serviceAreaController,
                title: AppStrings.serviceArea,
                hintText: AppStrings.enterSubCategory,
                readOnly: true,
              ),

              //Business DESCRIPTION
              // CustomTitleTextfieldWidget(
              //   controller: controller.businessDescriptionController,
              //   title: AppStrings.bsunessDescription,
              //   hintText: AppStrings.describeYourServices,
              // ),

              CustomButton(
                title: AppStrings.nextStep,
                onTap: () {
                  if (controller.validateForm()) { // 👈 Added validation
                    Get.toNamed(Routes.PRO_LICENSE_AND_INSURANCE);
                  }
                },
              ),
              40.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}