import 'dart:io';
import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/models/catergory_model.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../../widgets/app_text.dart';
import '../../../../../widgets/custom_bottom_sheet.dart';
import '../../../../../widgets/custom_button.dart';
import '../../../../../widgets/custom_dropdown_title_textfield.dart';
import '../../../../pro_create_business_details/pro_create_business_details_controller.dart';
import '../pro_community_controller.dart';
import '../pro_community_widget/pro_community_projects_widget.dart';

class ProProjectsTabView extends GetView<ProCommunityController> {
  const ProProjectsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProCommunityController>(
      builder: (controller) => Column(
        children: [
          _askCommunitySection(context),
          const Divider(),
          yHeight(6.h),
          _subTabsWidget(),
          yHeight(8.h),
          Expanded(child: _projectsList(context)),
        ],
      ),
    );
  }

  Widget _askCommunitySection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
      child: Row(
        children: [
          AppText(
            text: AppStrings.askTheCommunity,
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
          xWidth(8.w),
          Expanded(
            child: TextField(
              enabled: false,
              decoration: InputDecoration(
                hintText: "Ask here",
                hintStyle: TextStyle(
                  fontSize: 14.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey6A7282,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => BottomSheetCommon.showSheet(
              uploadPost(context),
              context: context,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.yellowFDC700,
                borderRadius: BorderRadius.circular(6),
              ),
              child: AppText(
                text: AppStrings.post,
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _subTabsWidget() {
    final categoryController =
        Get.isRegistered<ProCreateBusinessDetailsController>()
        ? Get.find<ProCreateBusinessDetailsController>()
        : Get.put(ProCreateBusinessDetailsController());

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
      child: SizedBox(
        height: 28.h,
        child: GetBuilder<ProCommunityController>(
          builder: (ctrl) {
            final categories = categoryController.categoryModel?.data ?? [];
            // Manual tabs
            final manualTabs = ["All", "Near Me"];
            return ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              // API + manual tabs
              itemCount: categories.length + manualTabs.length,
              separatorBuilder: (_, _) => xWidth(8.spMin),
              itemBuilder: (context, index) {
                String categoryName;
                // Manual tabs
                if (index < manualTabs.length) {
                  categoryName = manualTabs[index];
                } else {
                  // API categories
                  categoryName =
                      categories[index - manualTabs.length].categoryName ?? "";
                }
                bool isActive = ctrl.selectedProjectTabIndex.value == index;
                return GestureDetector(
                  onTap: () {
                    ctrl.setSelectedProjectTab(index, category: categoryName);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppColors.yellowFDC700
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: isActive
                            ? AppColors.yellowFDC700
                            : AppColors.grey6A7282.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Center(
                      child: AppText(
                        text: categoryName,
                        textSize: 14.spMin,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _projectsList(BuildContext context) {
    return GetBuilder<ProCommunityController>(
      id: 'projectsList',
      builder: (ctrl) {
        if (controller.isLoadPost) {
          return Center(child: CircularProgressIndicator(color: Colors.amber));
        }
        if (controller.proPostListingModel?.data?.isEmpty ?? false) {
          return Center(
            child: AppText(
              text: AppStrings.noProjectFound,
              textSize: 16.spMin,
              color: AppColors.grey6A7282,
            ),
          );
        }
        return ListView.builder(
          shrinkWrap: true,
          itemCount: controller.proPostListingModel?.data?.length ?? 0,
          itemBuilder: (_, index) {
            final project = controller.proPostListingModel?.data![index];
            if (project == null) return const SizedBox.shrink();
            final String fileName = (project.files?.isNotEmpty ?? false)
                ? (project.files!.first.file ?? "")
                : "";
            return GestureDetector(
              onTap: () => controller.communityPostDetail(id: project.id ?? 0),
              child: ProProjectCard(
                title: project.title?.capitalize ?? 'Untitled Project',
                imageAsset: fileName.isNotEmpty
                    ? "${Constants.profileDocumentPathUrl}/$fileName"
                    : "",
                price: "\$${project.amount}",
                completionTime: completeAt(project.completeAt ?? ""),
                location: project.location ?? "Unknown",
                likes: project.likesCount ?? 0,
                deletePost: () => controller.deleteCommunityPost(project.id),
                onAskAboutThis: () {},
                isLike: project.isLike ?? 0,
                onLike: () {
                  if (project.isLike == 0) {
                    controller.postLike(
                      communityID: project.id.toString(),
                      projectId: project.id,
                    );
                  } else {
                    controller.postUnLike(
                      communityID: project.id.toString(),
                      projectId: project.id,
                    );
                  }
                },
              ),
            );
          },
        );
      },
    );
  }
}

Widget uploadPost(BuildContext context) {
  ProCreateBusinessDetailsController cateroyController = Get.put(
    ProCreateBusinessDetailsController(),
  );
  final controller = Get.find<ProCommunityController>(); // ✅ FIXED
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
                  text: 'Create Post',
                  textSize: 22.spMin,
                  fontWeight: FontWeight.w500,
                ),
              ),
              GestureDetector(onTap: Get.back, child: Icon(Icons.close)),
            ],
          ),

          15.verticalSpace,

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
                      child: AppAssets.iconsPostUpload.svg(width: Get.width),
                    );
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
                controller.communityPostCall();
              }
            },
          ),
        ],
      ).paddingSymmetric(horizontal: 18),
    ),
  );
}
