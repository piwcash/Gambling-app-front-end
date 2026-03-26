import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/pro/pro_home/pro_home_controller.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../pro/pro_create_business_details/pro_create_business_details_controller.dart';
import '../../widgets/app_text.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_check_box_richtext.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: GetBuilder<ProHomeController>(
            builder: (controller) => Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      text: AppStrings.filter,
                      textSize: 24.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blue030712,
                    ),
                    InkWell(onTap: () => Get.back(), child: Icon(Icons.close)),
                  ],
                ),
                yHeight(25.spMin),
                // Category
                CommonMaterialCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: AppStrings.chooseCategory,
                        textSize: 18.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      yHeight(10.spMin),
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        itemCount:
                            Get.put(
                              ProCreateBusinessDetailsController(),
                            ).categoryModel?.data?.length ??
                            0,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          var data = Get.put(
                            ProCreateBusinessDetailsController(),
                          ).categoryModel?.data?[index];
                          return CustomCheckboxRichText(
                            borderColor: AppColors.greyD1D5DC,
                            value: controller.selectedCategoryIndex == index,
                            onChanged: (val) {
                              controller.selectCategory(
                                index,
                                data?.categoryName,
                              );
                            },
                            textSpans: title(data?.categoryName ?? ""),
                          ).paddingSymmetric(vertical: 5);
                        },
                      ),
                    ],
                  ),
                ),
                yHeight(20.spMin),
                // Budget Ranges
                CommonMaterialCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: AppStrings.budgetRange,
                        textSize: 18.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      yHeight(15.spMin),
                      CustomCheckboxRichText(
                        borderRadius: 10,
                        borderColor: AppColors.greyD1D5DC,
                        value:
                            controller.selectedBudget ==
                            AppStrings.zeroToHundred,
                        onChanged: (val) {
                          setState(
                            () => controller.selectedBudget =
                                AppStrings.zeroToHundred,
                          );
                        },
                        textSpans: title(AppStrings.zeroToHundred),
                      ),
                      yHeight(12.spMin),
                      CustomCheckboxRichText(
                        borderRadius: 10,
                        borderColor: AppColors.greyD1D5DC,
                        onChanged: (val) {
                          setState(
                            () => controller.selectedBudget =
                                AppStrings.hundredToFiveHun,
                          );
                        },
                        value:
                            controller.selectedBudget ==
                            AppStrings.hundredToFiveHun,
                        textSpans: title(AppStrings.hundredToFiveHun),
                      ),
                      yHeight(12.spMin),
                      CustomCheckboxRichText(
                        borderRadius: 10,
                        borderColor: AppColors.greyD1D5DC,
                        value:
                            controller.selectedBudget ==
                            AppStrings.fiveHunToOneThousand,
                        onChanged: (val) {
                          setState(
                            () => controller.selectedBudget =
                                AppStrings.fiveHunToOneThousand,
                          );
                        },
                        textSpans: title(AppStrings.fiveHunToOneThousand),
                      ),
                      yHeight(12.spMin),
                      CustomCheckboxRichText(
                        borderRadius: 10,
                        borderColor: AppColors.greyD1D5DC,
                        value:
                            controller.selectedBudget == AppStrings.onethousand,
                        onChanged: (val) {
                          setState(
                            () => controller.selectedBudget =
                                AppStrings.onethousand,
                          );
                        },
                        textSpans: title(AppStrings.onethousand),
                      ),
                    ],
                  ),
                ),
                yHeight(20.spMin),
                // Posted Time
                CommonMaterialCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: "${AppStrings.posted} Time",
                        textSize: 18.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      yHeight(15.spMin),
                      CustomCheckboxRichText(
                        borderRadius: 10,
                        borderColor: AppColors.greyD1D5DC,
                        value:
                            controller.selectedPostedTime == AppStrings.anytime,
                        onChanged: (val) {
                          setState(
                            () => controller.selectedPostedTime =
                                AppStrings.anytime,
                          );
                        },
                        textSpans: title(AppStrings.anytime),
                      ),
                      yHeight(12.spMin),
                      CustomCheckboxRichText(
                        borderRadius: 10,
                        borderColor: AppColors.greyD1D5DC,
                        value:
                            controller.selectedPostedTime == AppStrings.Today,
                        onChanged: (val) {
                          setState(
                            () => controller.selectedPostedTime =
                                AppStrings.Today,
                          );
                        },
                        textSpans: title(AppStrings.Today),
                      ),
                      yHeight(12.spMin),
                      CustomCheckboxRichText(
                        borderRadius: 10,
                        borderColor: AppColors.greyD1D5DC,
                        value:
                            controller.selectedPostedTime ==
                            AppStrings.thisWeek,
                        onChanged: (val) {
                          setState(
                            () => controller.selectedPostedTime =
                                AppStrings.thisWeek,
                          );
                        },
                        textSpans: title(AppStrings.thisWeek),
                      ),
                      yHeight(12.spMin),
                      CustomCheckboxRichText(
                        borderRadius: 10,
                        borderColor: AppColors.greyD1D5DC,
                        value:
                            controller.selectedPostedTime ==
                            AppStrings.thisMonth,
                        onChanged: (val) {
                          setState(
                            () => controller.selectedPostedTime =
                                AppStrings.thisMonth,
                          );
                        },
                        textSpans: title(AppStrings.thisMonth),
                      ),
                    ],
                  ),
                ),
                yHeight(35.spMin),
                CustomButton(
                  height: 54,
                  backGroundColor: AppColors.yellowFDC700,
                  borderRadius: 12,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  textFontWeight: FontWeight.w500,
                  textSize: 16.spMin,
                  title: AppStrings.applyFilter,
                  onTap: () {
                    if (controller.filterValidation()) {
                      controller.filterCall();
                    }
                  },
                ),
              ],
            ).paddingSymmetric(horizontal: 18, vertical: 20),
          ),
        ),
      ),
    );
  }
}

List<TextSpan> title(String? text) {
  return [
    TextSpan(
      text: text,
      style: TextStyle(
        color: AppColors.blue101828,
        fontWeight: FontWeight.w400,
        fontSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
  ];
}
