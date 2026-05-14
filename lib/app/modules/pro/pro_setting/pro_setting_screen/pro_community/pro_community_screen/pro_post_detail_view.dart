import 'dart:io';
import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/models/catergory_model.dart';
import 'package:capturepro/app/modules/pro/pro_create_business_details/pro_create_business_details_controller.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/custom_bottom_sheet.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../../widgets/app_text.dart';
import '../../../../../widgets/custom_button.dart';
import '../../../../../widgets/custom_cache_network_image_widget.dart';
import '../../../../../widgets/custom_dropdown_title_textfield.dart';
import '../pro_community_controller.dart';

class ProPostDetailView extends StatelessWidget {
  const ProPostDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.communityDetail),
      body: GetBuilder<ProCommunityController>(
        builder: (controller) {
          final data = controller.communityPostDetailModel?.data;
          return Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.greyE5E7EB),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                      color: Colors.black.withValues(alpha: .1),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(14, 14, 14, 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      userImages(image: data?.user?.photo ?? ""),
                      xWidth(12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                AppText(
                                  text: data?.user?.fullName!.capitalize ?? "",
                                  textSize: 18.spMin,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black,
                                ),
                                xWidth(1.w),

                                Icon(
                                  Icons.verified,
                                  size: 18,
                                  color: Colors.teal,
                                ),
                              ],
                            ),
                            yHeight(4.h),
                            AppText(
                              text: data?.category!.capitalize ?? "",
                              textSize: 14.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey6A7282,
                            ),
                            yHeight(8.h),
                            Wrap(
                              spacing: 14,
                              runSpacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                _ratingRow(),
                                _locationRow(
                                  location:
                                      data?.user?.location ?? "Not update",
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              yHeight(10.h),
              Material(
                borderRadius: BorderRadius.circular(15),
                elevation: 0.5,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: AppColors.whiteE9ECED, width: 0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppText(
                              text: data?.title?.capitalize ?? "",
                              textSize: 16.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                              color: AppColors.blue101828,
                            ),
                            GestureDetector(
                              onTap: () => BottomSheetCommon.showSheet(
                                updatePost(context),
                                context: context,
                              ),
                              child: AppAssets.iconsFullEdit.svg(),
                            ),
                          ],
                        ),
                        CustomCacheNetworkImage(
                          width: context.width,
                          height: 140.h,
                          fit: BoxFit.cover,
                          img:
                              "${Constants.profileDocumentPathUrl}/${controller.communityPostDetailModel?.data?.files?.first.file}",
                        ).paddingSymmetric(vertical: 10.h),
                        AppText(
                          text:
                              "Amount \$${controller.communityPostDetailModel?.data?.amount ?? 0}",
                          textSize: 14.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          color: AppColors.blue101828,
                        ),
                        yHeight(5.h),
                        AppText(
                          text:
                              "Completed in ${completeAt(controller.communityPostDetailModel?.data?.completeAt ?? "")}",
                          textSize: 14.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          color: AppColors.blue4A5565,
                        ),
                        yHeight(25.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: CustomButton(
                                height: 40,
                                title: AppStrings.contactPro,
                                backGroundColor: AppColors.yellowFDC700,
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
                                height: 40,
                                backGroundColor: AppColors.white,
                                borderRadius: 12,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                textFontWeight: FontWeight.w500,
                                textSize: 16.spMin,
                                title: AppStrings.viewProfile,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ).paddingSymmetric(horizontal: 18.w, vertical: 10);
        },
      ),
    );
  }

  SizedBox userImages({String? image}) {
    return SizedBox(
      width: 65,
      height: 75,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.center,
            child: CustomCacheNetworkImage(
              width: 65,
              height: 65,
              fit: BoxFit.cover,
              borderRadius: 35,
              img: "${Constants.profilePhotoPathUrl}/$image",
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 5, right: 10),
              child: AppAssets.iconsMedal.svg(width: 0, height: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget updatePost(BuildContext context) {
    ProCreateBusinessDetailsController cateroyController = Get.put(
      ProCreateBusinessDetailsController(),
    );
    final controller = Get.find<ProCommunityController>(); // ✅ FIXED
    final data = controller.communityPostDetailModel?.data;

    if (data != null) {
      controller.title.text = data.title ?? "";
      controller.location.text = data.user?.location ?? "";
      controller.amount.text = data.amount?.toString() ?? "";
      controller.completedAt.text = data.completeAt ?? "";
      if (data.category != null) {
        final selectedCat = cateroyController.categories.firstWhere(
          (cat) => cat.categoryName == data.category,
          orElse: () => cateroyController.categories.first,
        );
        cateroyController.selectedCategory.value = selectedCat;
        controller.categorys.text = selectedCat.categoryName ?? "";
      }
      if (data.files != null && data.files!.isNotEmpty) {
        controller.updateImages = data.files!.first.file;
      }
    }
    return SafeArea(
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            yHeight(15.h),

            /// Header
            Row(
              children: [
                Expanded(
                  child: AppText(
                    text: 'Update Post',
                    textSize: 22.spMin,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                GestureDetector(onTap: Get.back, child: Icon(Icons.close)),
              ],
            ),
            10.verticalSpace,
            AppText(
              text: AppStrings.photos,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),

            GetBuilder<ProCommunityController>(
              id: 'uploadPostImage',
              builder: (ctrl) {
                return ctrl.uploadImag != null && ctrl.uploadImag!.isNotEmpty
                    ? GestureDetector(
                        onTap: () => ctrl.cameraHelper.openImagePicker(
                          fileType: 'uploadPost',
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            File(ctrl.uploadImag!),
                            height: 110.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ).paddingSymmetric(vertical: 10)
                    : GestureDetector(
                        onTap: () => ctrl.cameraHelper.openImagePicker(
                          fileType: 'uploadPost',
                        ),
                        child: CustomCacheNetworkImage(
                          img:
                              "${Constants.profileDocumentPathUrl}/${ctrl.updateImages}",
                          width: context.width,
                          height: 130.h,
                          fit: BoxFit.cover,
                        ),
                      ).paddingSymmetric(vertical: 10);
              },
            ),

            /// Fields
            CustomTitleTextfieldWidget(
              controller: controller.title,
              title: AppStrings.title,
              hintText: AppStrings.enterTitle,
            ),

            Obx(
              () => CustomDropdownTitleTextfield<CategoryData>(
                controller: controller.categorys,
                title: AppStrings.category,
                hintText: AppStrings.enterSubject,
                suffixIcon: AppAssets.iconsArrowDown.svg(),
                readOnly: true,
                isDropdown: true,
                dropdownValue: cateroyController.selectedCategory.value,
                dropdownItems: cateroyController.categories.map((category) {
                  return CustomDropdownItem<CategoryData>(
                    value: category,
                    label: category.categoryName ?? '',
                  );
                }).toList(),
                onDropdownChanged: (CategoryData? newValue) {
                  cateroyController.selectedCategory.value = newValue;
                  controller.categorys.text = newValue?.categoryName ?? "";
                },
              ),
            ),
            CustomTitleTextfieldWidget(
              controller: controller.location,
              title: AppStrings.location,
              hintText: AppStrings.enterLocation,
              inputType: TextInputType.number,
            ),

            CustomTitleTextfieldWidget(
              controller: controller.amount,
              title: AppStrings.amount,
              hintText: AppStrings.enterAmount,
              inputType: TextInputType.number,
            ),
            CustomTitleTextfieldWidget(
              controller: controller.completedAt,
              title: AppStrings.completeAt,
              readOnly: true,
              hintText: "dd/mm/yyyy",
              suffixIcon: AppAssets.iconsCalendar.svg(),
              onTapOnTextfield: () async {
                final selectedDate = await showCustomDatePicker(
                  context,
                  false,
                  initialDate: DateTime.now(),
                );
                if (selectedDate != null) {
                  controller.completedAt.text = DateFormat(
                    'MM-dd-yyyy',
                  ).format(selectedDate);
                }
              },

              onTapSuffixIcon: () async {
                final selectedDate = await showCustomDatePicker(
                  context,
                  false,
                  initialDate: DateTime.now(),
                );
                if (selectedDate != null) {
                  controller.completedAt.text = DateFormat(
                    'MM-dd-yyyy',
                  ).format(selectedDate);
                }
              },
            ),

            /// Submit
            CustomButton(
              title: AppStrings.submit,
              onTap: () {
                if (controller.validateForm()) {
                  controller.updateCommunityPost(postID: data?.id.toString());
                }
              },
            ),
          ],
        ).paddingSymmetric(horizontal: 18),
      ),
    );
  }
}

Widget _ratingRow() {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      AppAssets.iconsShineStar.png(width: 14, height: 14),
      xWidth(4.w),
      AppText(
        text: "4.5",
        textSize: 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w600,
        color: AppColors.black0A0A0A,
      ),
      AppText(
        text: "(89 reviews)",
        textSize: 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.black0A0A0A,
      ),
    ],
  );
}

Widget _locationRow({String? location}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppAssets.iconsLocation.svg(width: 14, height: 14),
      xWidth(4.w),
      Expanded(
        child: AppText(
          text: location!,
          textSize: 14.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w500,
          color: AppColors.grey6A7282,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );
}
