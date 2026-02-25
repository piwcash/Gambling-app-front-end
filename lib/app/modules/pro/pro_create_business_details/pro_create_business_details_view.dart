import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_dropdown_title_textfield.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../models/catergory_model.dart';
import '../../../models/subcategory_model.dart';
import '../../widgets/common_back_app_bar.dart';
import '../../widgets/loaing__icons.dart';

class ProCreateBusinessDetailsView
    extends GetView<ProCreateBusinessDetailsController> {
  const ProCreateBusinessDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.businessDetails),
      body: SingleChildScrollView(
        child: Form(
          key: controller.createBusinessKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: AppAssets.iconsBasicInfoStrip.svg(
                  width: context.width * .75,
                ),
              ).paddingSymmetric(vertical: 10),

                //ROLE
                CustomTitleTextfieldWidget(
                  controller: controller.roleController,
                  title: AppStrings.role,
                  hintText: AppStrings.enterRole,
                  suffixIcon: AppAssets.iconsArrowDown.svg(),
                  inputType: TextInputType.number,
                ),
                // ✅ Category Dropdown
                Obx(
                  () => CustomDropdownTitleTextfield<CategoryData>(
              yHeight(15.h),

              AppText(
                text: AppStrings.businessInformation,
                textSize: 20.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
              ),

              yHeight(4.spMin),

              AppText(
                text: AppStrings.tellUsAboutYourBusiness,
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                color: AppColors.blue4A5565,
              ),

              yHeight(15.spMin),

              /// Business Name
              CustomTitleTextfieldWidget(
                controller: controller.businessNameController,
                title: AppStrings.businessName,
                hintText: AppStrings.enterv,
              ),

              /// Role
              CustomTitleTextfieldWidget(
                controller: controller.roleController,
                title: AppStrings.role,
                hintText: AppStrings.enterRole,
              ),

              /// Category Dropdown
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
                    dropdownItems: controller.categories.map((category) {
                      return CustomDropdownItem<CategoryData>(
                        value: category,
                        label: category.categoryName ?? '',
                      );
                    }).toList(),
                    onDropdownChanged: (CategoryData? newValue) {
                      controller.selectCategory(newValue);
                    },
                  )),

              /// Subcategory Dropdown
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
                      dropdownItems:
                      controller.subCategories.map((subCategory) {
                        return CustomDropdownItem<SubcategoryData>(
                          value: subCategory,
                          label: subCategory.subcategoryName ?? '',
                        );
                      }).toList(),
                      onDropdownChanged: (SubcategoryData? newValue) {
                        controller.selectedSubCategory(newValue);
                      },
                    ),
                  );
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
                );
              }),

              /// Service Area
              CustomTitleTextfieldWidget(
                controller: controller.serviceAreaController,
                title: AppStrings.serviceArea,
                hintText: AppStrings.enterSubCategory,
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
                  if (controller.createProfileValid()) {
                    controller.createBusinessCall();
                  }
                },
              ),

              yHeight(20.spMin),
            ],
          ).paddingSymmetric(horizontal: 18),
        ),
      ),
    );
  }
}
