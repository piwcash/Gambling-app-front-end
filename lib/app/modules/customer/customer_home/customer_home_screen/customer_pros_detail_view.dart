import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/modules/widgets/dynamic_reviews_card.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/get_utils/get_utils.dart';
import '../../../widgets/custom_button.dart';
import '../customer_home_controller.dart';
import '../customer_home_widgets/pros_details_header.dart';

class CustomerProsDetailView extends StatelessWidget {
  const CustomerProsDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.proDetails),
      body: GetBuilder<CustomerHomeController>(
        builder: (controller) => SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProsDetailHeader(
                controller: controller,
              ).paddingSymmetric(vertical: 20.h),
              Row(
                children: [
                  selecterList(
                    title: "Request Booking",
                    color: AppColors.yellowFDC700,
                    widths: 128,
                  ),
                  selecterList(title: "Contact", widths: 90),
                  selecterList(title: "Share", widths: 80),
                ],
              ),
              yHeight(15.h),
              // About
              CommonMaterialCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: AppStrings.about,
                      textSize: 20.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                    ),
                    yHeight(10.h),
                    AppText(
                      text: AppStrings.aboutDescriptionPros,
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black364153,
                      lineHeight: 1.4,
                    ),

                    Row(
                      children: [
                        AppAssets.iconsCircleCheckorange.svg(),
                        xWidth(8.w),
                        AppText(
                          text: AppStrings.cleaningServices,
                          textSize: 14.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black364153,
                          lineHeight: 1.4,
                        ),
                      ],
                    ).paddingSymmetric(horizontal: 8, vertical: 12.h),

                    // Year experience and happy client, satisfaction
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        userExperience(
                          count:
                              "${extractNumber(controller.proBusinessDetailModel?.data?.experience ?? "")}+",
                          title: AppStrings.yearExperience,
                        ),
                        xWidth(15.w),
                        userExperience(
                          count: "500+",
                          title: AppStrings.happyClient,
                        ),
                        xWidth(15.w),
                        userExperience(
                          count: "90%",
                          title: AppStrings.satisfactionRate,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              yHeight(15.h),
              // Services offered
              CommonMaterialCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: AppStrings.serviceOffer,
                      textSize: 20.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                    ),
                    yHeight(15.h),
                    // Service type
                    CommonMaterialCard(
                      padding: EdgeInsetsGeometry.all(10),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              AppText(
                                text: "Deep cleaning",
                                textSize: 18.spMin,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w500,
                              ),
                              xWidth(7.w),
                              statusServices("Popular"),
                              Spacer(),
                              Column(
                                children: [
                                  AppText(
                                    text: "\$90",
                                    textSize: 18.spMin,
                                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  AppText(
                                    text: "2-3 hours",
                                    textSize: 12.spMin,
                                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          yHeight(10.h),
                          AppText(
                            text:
                                "Specialized cleaning after renovation or construction work.",
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.black364153,
                            lineHeight: 1.3,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              yHeight(15.h),
              // Reviews and Rating section
              CommonMaterialCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: AppStrings.reviews,
                      textSize: 20.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                    ),

                    DynamicReviewsCard(
                      averageRating: 4.5,
                      totalReviews: 89,
                      ratingCounts: const {5: 80, 4: 70, 3: 60, 2: 30, 1: 11},
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomCacheNetworkImage(
                          img: AppStrings.userNetworkImg,
                          size: 55.w,
                          shape: ImageShape.circle,
                        ),
                        xWidth(10.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                text: "Alice Mark",
                                textSize: 18.spMin,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w500,
                              ),
                              yHeight(2.h),
                              Row(
                                children: [
                                  for (var i = 0; i < 4; i++)
                                    AppAssets.iconsStar.svg(width: 20.w),
                                ],
                              ),
                              yHeight(5.h),
                              AppText(
                                text: "December 15, 2025 price",
                                textSize: 15.spMin,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w500,
                                color: AppColors.darkBlue,
                              ),
                              yHeight(5.h),
                              AppText(
                                text:
                                    "Alicia did an amazing job! My house has never been cleaner. She was professional, thorough, and respectful of my belongings. I'll definitely be hiring her again!",
                                textSize: 14.spMin,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w400,
                                color: AppColors.black364153,
                                lineHeight: 1.3,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              yHeight(15.h),
              //  Portfolio
              CommonMaterialCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: AppStrings.portffolio,
                      textSize: 20.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                    ),
                    yHeight(15.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomCacheNetworkImage(
                            img: AppStrings.userNetworkImg,
                            width: 170.w,
                            height: 120.h,
                          ),
                        ),
                        xWidth(10.w),
                        Expanded(
                          child: CustomCacheNetworkImage(
                            img: AppStrings.userNetworkImg,
                            width: 170.w,
                            height: 120.h,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              yHeight(15.h),
              // Book a services
              CommonMaterialCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: AppStrings.bookServices,
                      textSize: 20.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                    ),
                    yHeight(15.h),

                    CustomTitleTextfieldWidget(
                      controller: TextEditingController(),
                      title: AppStrings.selectService,
                      hintText: AppStrings.selectSubCategory,
                      suffixIcon: AppAssets.iconsArrowDown.svg(),
                    ),

                    CustomTitleTextfieldWidget(
                      controller: TextEditingController(),
                      title: AppStrings.date,
                      hintText: AppStrings.mmddyyyy,
                      suffixIcon: AppAssets.iconsCalendar.svg(width: 18),
                    ),

                    CustomTitleTextfieldWidget(
                      controller: TextEditingController(),
                      title: AppStrings.time,
                      hintText: AppStrings.selectTime,
                      suffixIcon: AppAssets.iconsArrowDown.svg(),
                    ),

                    // Total calculation
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: AppStrings.service,
                              textSize: 16.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey6A7282,
                            ),
                            yHeight(5.h),
                            AppText(
                              text: AppStrings.serviceFee,
                              textSize: 16.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey6A7282,
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            AppText(
                              text: "\$90.00 ",
                              textSize: 16.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey6A7282,
                            ),
                            yHeight(5.h),
                            AppText(
                              text: "\$5.00 ",
                              textSize: 16.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey6A7282,
                            ),
                          ],
                        ),
                      ],
                    ),
                    AppAssets.iconsFilterLine
                        .svg(color: AppColors.greyD9D9D9)
                        .paddingSymmetric(vertical: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: AppStrings.total,
                              textSize: 18.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            AppText(
                              text: "\$5.00 ",
                              textSize: 18.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ],
                    ),

                    yHeight(15.h),
                    CustomButton(
                      height: 43,
                      backGroundColor: AppColors.yellowFDC700,
                      borderRadius: 12,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      textFontWeight: FontWeight.w500,
                      textSize: 14.spMin,
                      title: AppStrings.requestBooking,
                    ),
                  ],
                ),
              ),
            ],
          ).paddingSymmetric(horizontal: 18),
        ),
      ),
    );
  }
}

Widget selecterList({String? title, Color? color, double? widths}) {
  return CustomButton(
    height: 35.h,
    width: widths?.w,
    borderColor: AppColors.greyDFDADA,
    backGroundColor: color ?? AppColors.white,
    borderRadius: 12,
    borderWidth: 1,
    fontFamily: AppStrings.fontFamilyRocGrotesk,
    textFontWeight: FontWeight.w500,
    textSize: 14.spMin,
    title: title,
  ).paddingOnly(right: 4.w);
}

Widget userExperience({String? count, String? title}) {
  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        AppText(
          text: count!,
          textSize: 22.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w500,
        ),
        yHeight(8.h),
        AppText(
          text: title!,
          textSize: 14.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w400,
          color: AppColors.black364153,
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}

///  Services status
Widget statusServices(String? title) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: AppColors.greyD08700.withValues(alpha: .07),
      border: Border.all(color: AppColors.greyD08700.withValues(alpha: .4)),
    ),
    padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
    child: AppText(
      text: title!,
      textSize: 12.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: AppColors.grey894B00,
    ),
  );
}
