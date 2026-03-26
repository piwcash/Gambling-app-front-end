import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_create_business_details/pro_create_business_details_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_dropdown_title_textfield.dart';
import 'package:capturepro/app/modules/widgets/pro_profile_step_appbar_widget.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../models/catergory_model.dart';
import '../../../models/subcategory_model.dart';
import '../../widgets/loaing__icons.dart';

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
          child: Form(
            key: controller.createBusinessKey,
            child: Column(
              children: [
                //Business NAME
                CustomTitleTextfieldWidget(
                  controller: controller.businessNameController,
                  title: AppStrings.businessName,
                  hintText: AppStrings.enterv,
                ),

                //ROLE
                CustomTitleTextfieldWidget(
                  controller: controller.roleController,
                  title: AppStrings.hourlyRate,
                  hintText: AppStrings.hourlyRatetext,
                  inputType: TextInputType.number,
                ),
                // ✅ Category Dropdown
                Obx(
                  () => CustomDropdownTitleTextfield<CategoryData>(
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
                      CategoryData category,
                    ) {
                      return CustomDropdownItem<CategoryData>(
                        value: category,
                        label: category.categoryName ?? '',
                      );
                    }).toList(),
                    onDropdownChanged: (CategoryData? newValue) {
                      controller.selectCategory(newValue);
                      controller.selectedSubCategories.clear();
                    },
                  ),
                ),

                // ✅ Subcategory Dropdown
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
                          SubcategoryData subCategory,
                        ) {
                          return CustomDropdownItem<SubcategoryData>(
                            value: subCategory,
                            label: subCategory.subcategoryName ?? '',
                          );
                        }).toList(),
                        onDropdownChanged: (SubcategoryData? newValue) {
                          controller.selectedSubCategory(newValue);
                          controller.addSubCategory(newValue!);
                        },
                      ),
                    ),
                  );
                }),

                Obx(() {
                  return Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: controller.selectedSubCategories.map((
                      subCategory,
                    ) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.greyE5E7EB,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppText(
                              text: subCategory.subcategoryName ?? "",
                              textSize: 12.spMin,
                              color: AppColors.blue4A5565,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                            ),
                            xWidth(5),
                            GestureDetector(
                              onTap: () =>
                                  controller.removeSubCategory(subCategory),
                              child: Icon(Icons.close, size: 16),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ).paddingOnly(bottom: 5.h);
                }),

                //SERVICE AREA
                CustomTitleTextfieldWidget(
                  controller: controller.serviceAreaController,
                  title: AppStrings.serviceArea,
                  hintText: AppStrings.enterServiceArea,
                ),
                CustomButton(
                  title: AppStrings.nextStep,
                  onTap: () {
                    if (controller.createProfileValid()) {
                      controller.createBusinessCall();
                    }
                  },
                ),
                40.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
