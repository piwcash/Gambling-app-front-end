import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_check_box_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/util/exports.dart';
import '../../../../constants/app_strings.dart';

class SortByBottomSheet extends StatelessWidget {
  const SortByBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerHomeController());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              text: AppStrings.sortedby,
              textSize: 24.spMin,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
            InkWell(onTap: () => Get.back(), child: const Icon(Icons.close)),
          ],
        ).paddingAll(15),
        AppAssets.iconsFilterLine.svg(),
        // ✅ Sort By list
        ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: controller.sortByListing.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Obx(() {
              final isSelected = controller.sortByIndex.value == index;
              return Column(
                children: [
                  InkWell(
                    onTap: () => controller.selectSortBy(index),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildText(title: controller.sortByListing[index]),
                        CustomCheckbox(
                          value: isSelected,
                          onChanged: (val) {
                            controller.selectSortBy(index);
                          },
                        ),
                      ],
                    ).paddingSymmetric(horizontal: 15, vertical: 12),
                  ),
                  AppAssets.iconsFilterLine.svg(color: AppColors.greyE8E4E4),
                ],
              );
            });
          },
        ),

        yHeight(10.h),

        // Title
        AppText(
          text: AppStrings.projectType,
          textSize: 24.spMin,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
        ).paddingSymmetric(horizontal: 15.w),
        yHeight(5.h),
        // ✅ Project Type list
        ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: controller.projectType.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Obx(() {
              final isSelected = controller.projectTypeIndex.value == index;
              return Column(
                children: [
                  InkWell(
                    onTap: () => controller.selectProjectType(index),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildText(title: controller.projectType[index]),
                        CustomCheckbox(
                          value: isSelected,
                          onChanged: (val) {
                            controller.selectProjectType(index);
                          },
                        ),
                      ],
                    ).paddingSymmetric(horizontal: 15, vertical: 12),
                  ),
                  AppAssets.iconsFilterLine.svg(color: AppColors.greyE8E4E4),
                ],
              );
            });
          },
        ),
      ],
    );
  }
}

Widget buildText({String? title}) {
  return AppText(
    text: title!,
    textSize: 18.spMin,
    fontWeight: FontWeight.w400,
    fontFamily: AppStrings.fontFamilyRocGrotesk,
    color: AppColors.blue101828,
  );
}
