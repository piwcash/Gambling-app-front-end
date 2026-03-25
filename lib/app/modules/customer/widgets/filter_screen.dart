import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/app_text.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_check_box_richtext.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String? selectedCategory;
  String? selectedBudget;
  String? selectedPostedTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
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
                    yHeight(15.spMin),

                    CustomCheckboxRichText(
                      borderColor: AppColors.greyD1D5DC,
                      value: selectedCategory == AppStrings.plumbing,
                      onChanged: (val) {
                        setState(() => selectedCategory = AppStrings.plumbing);
                      },
                      textSpans: title(AppStrings.plumbing),
                    ),
                    // yHeight(12.spMin),
                    // CustomCheckboxRichText(
                    //   borderColor: AppColors.greyD1D5DC,
                    //   onChanged: (val) {
                    //     setState(
                    //       () => selectedCategory = AppStrings.electrical,
                    //     );
                    //   },
                    //   value: selectedCategory == AppStrings.electrical,
                    //   textSpans: title(AppStrings.electrical),
                    // ),
                    // yHeight(12.spMin),
                    // CustomCheckboxRichText(
                    //   borderColor: AppColors.greyD1D5DC,
                    //   value: selectedCategory == AppStrings.painting,
                    //   onChanged: (val) {
                    //     setState(() => selectedCategory = AppStrings.painting);
                    //   },
                    //   textSpans: title(AppStrings.painting),
                    // ),
                    // yHeight(12.spMin),
                    // CustomCheckboxRichText(
                    //   borderColor: AppColors.greyD1D5DC,
                    //   value: selectedCategory == AppStrings.landscaping,
                    //   onChanged: (val) {
                    //     setState(
                    //       () => selectedCategory = AppStrings.landscaping,
                    //     );
                    //   },
                    //   textSpans: title(AppStrings.landscaping),
                    // ),
                    // yHeight(12.spMin),
                    // CustomCheckboxRichText(
                    //   borderColor: AppColors.greyD1D5DC,
                    //   value: selectedCategory == AppStrings.carpentry,
                    //   onChanged: (val) {
                    //     setState(() => selectedCategory = AppStrings.carpentry);
                    //   },
                    //   textSpans: title(AppStrings.carpentry),
                    // ),
                    // yHeight(12.spMin),
                    // CustomCheckboxRichText(
                    //   borderColor: AppColors.greyD1D5DC,
                    //   value: selectedCategory == AppStrings.cleaning,
                    //   onChanged: (val) {
                    //     setState(() => selectedCategory = AppStrings.cleaning);
                    //   },
                    //   textSpans: title(AppStrings.cleaning),
                    // ),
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
                      value: selectedBudget == AppStrings.zeroToHundred,
                      onChanged: (val) {
                        setState(
                          () => selectedBudget = AppStrings.zeroToHundred,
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
                          () => selectedBudget = AppStrings.hundredToFiveHun,
                        );
                      },
                      value: selectedBudget == AppStrings.hundredToFiveHun,
                      textSpans: title(AppStrings.hundredToFiveHun),
                    ),
                    yHeight(12.spMin),
                    CustomCheckboxRichText(
                      borderRadius: 10,
                      borderColor: AppColors.greyD1D5DC,
                      value: selectedBudget == AppStrings.fiveHunToOneThousand,
                      onChanged: (val) {
                        setState(
                          () =>
                              selectedBudget = AppStrings.fiveHunToOneThousand,
                        );
                      },
                      textSpans: title(AppStrings.fiveHunToOneThousand),
                    ),
                    yHeight(12.spMin),
                    CustomCheckboxRichText(
                      borderRadius: 10,
                      borderColor: AppColors.greyD1D5DC,
                      value: selectedBudget == AppStrings.onethousand,
                      onChanged: (val) {
                        setState(() => selectedBudget = AppStrings.onethousand);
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
                      value: selectedPostedTime == AppStrings.anytime,
                      onChanged: (val) {
                        setState(() => selectedPostedTime = AppStrings.anytime);
                      },
                      textSpans: title(AppStrings.anytime),
                    ),
                    yHeight(12.spMin),
                    CustomCheckboxRichText(
                      borderRadius: 10,
                      borderColor: AppColors.greyD1D5DC,
                      value: selectedPostedTime == AppStrings.Today,
                      onChanged: (val) {
                        setState(() => selectedPostedTime = AppStrings.Today);
                      },
                      textSpans: title(AppStrings.Today),
                    ),
                    yHeight(12.spMin),
                    CustomCheckboxRichText(
                      borderRadius: 10,
                      borderColor: AppColors.greyD1D5DC,
                      value: selectedPostedTime == AppStrings.thisWeek,
                      onChanged: (val) {
                        setState(
                          () => selectedPostedTime = AppStrings.thisWeek,
                        );
                      },
                      textSpans: title(AppStrings.thisWeek),
                    ),
                    yHeight(12.spMin),
                    CustomCheckboxRichText(
                      borderRadius: 10,
                      borderColor: AppColors.greyD1D5DC,
                      value: selectedPostedTime == AppStrings.thisMonth,
                      onChanged: (val) {
                        setState(
                          () => selectedPostedTime = AppStrings.thisMonth,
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
              ),
            ],
          ).paddingSymmetric(horizontal: 18, vertical: 20),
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
