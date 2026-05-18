import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_more_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/common_back_app_bar.dart';

class CustomerProfileManagement extends GetView<CustomerMoreController> {
  const CustomerProfileManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.profileManagement),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User data card
            Stack(
              children: [
                CommonMaterialCard(
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          CustomCacheNetworkImage(
                            img:
                                "${Constants.profilePhotoPathUrl}/${controller.profileModel?.data?.photo ?? ""}",
                            shape: ImageShape.circle,
                            size: 75.w,
                          ),
                          xWidth(17.spMin),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // user name
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  textTitle(
                                    title:
                                        (controller
                                            .profileModel
                                            ?.data
                                            ?.fullName) ??
                                        "Not update",
                                    size: 24,
                                    color: AppColors.black0A0A0A,
                                  ),
                                  xWidth(5.spMin),
                                  AppAssets.iconsVerify.svg(),
                                ],
                              ),

                              yHeight(6.spMin),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  AppAssets.iconsMail.svg(
                                    width: 16,
                                    height: 16,
                                  ),
                                  xWidth(4.spMin),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 3),
                                    child: textTitle(
                                      title:
                                          controller
                                              .profileModel
                                              ?.data
                                              ?.email ??
                                          "Not update",
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                              yHeight(3.spMin),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  AppAssets.iconsPhoneCall.svg(
                                    width: 16,
                                    height: 16,
                                  ),
                                  xWidth(4.spMin),
                                  Padding(
                                    padding: EdgeInsets.only(top: 5),
                                    child: textTitle(
                                      title:
                                          controller
                                              .profileModel
                                              ?.data
                                              ?.mobile ??
                                          "Not update",
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      AppAssets.iconsLine.svg().paddingSymmetric(vertical: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          yHeight(6.spMin),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              AppAssets.iconsLocationMag.svg(),
                              xWidth(4.spMin),
                              Padding(
                                padding: const EdgeInsets.only(top: 3),
                                child: textTitle(
                                  title: 'Address',
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          yHeight(3.spMin),
                          Padding(
                            padding: EdgeInsets.only(top: 5),
                            child: textTitle(
                              title: (controller.profileModel?.data?.location),
                              fontWeight: FontWeight.w500,
                              color: AppColors.black0A0A0A,
                            ),
                          ),
                        ],
                      ),
                      yHeight(15.spMin),
                      CustomButton(
                        height: 43,
                        backGroundColor: AppColors.yellowFDC700,
                        borderRadius: 12,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        textFontWeight: FontWeight.w500,
                        textSize: 16.spMin,
                        title: AppStrings.editProfile,
                        onTap: () => Get.toNamed(Routes.PRO_EDIT_PROFILE),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 15,
                  top: 10,
                  child: AppAssets.iconsSubCap.svg(),
                ),
              ],
            ).paddingSymmetric(horizontal: 18),

            yHeight(24.spMin),

            // Saved Professionals Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: textTitle(
                title: 'Saved Professionals',
                size: 20,
                color: AppColors.black0A0A0A,
                fontWeight: FontWeight.w600,
              ),
            ),

            yHeight(16.spMin),

            // Professional Cards List
            professionalCard(
              name: 'John Smith',
              rating: 4.5,
              reviews: 139,
              category: 'Construction',
              description:
                  'I have over 10 years of experience in kitchen renovations. I can complete this project within 5 weeks with high-quality materials.',
            ),

            yHeight(12.spMin),

            professionalCard(
              name: 'Mike Davis',
              rating: 4.5,
              reviews: 139,
              category: 'Plumbing',
              description:
                  'I have over 10 years of experience in kitchen renovations. I can complete this project within 5 weeks with high-quality materials.',
            ),

            yHeight(12.spMin),

            professionalCard(
              name: 'Sarah Johnson',
              rating: 4.5,
              reviews: 139,
              category: 'Construction',
              description:
                  'I have over 10 years of experience in kitchen renovations. I can complete this project within 5 weeks with high-quality materials.',
            ),

            yHeight(12.spMin),

            professionalCard(
              name: 'John Smith',
              rating: 4.5,
              reviews: 139,
              category: 'Electrical',
              description:
                  'I have over 10 years of experience in kitchen renovations. I can complete this project within 5 weeks with high-quality materials.',
            ),

            yHeight(24.spMin),
          ],
        ),
      ),
    );
  }

  Widget professionalCard({
    required String name,
    required double rating,
    required int reviews,
    required String category,
    required String description,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 18),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.greyD1D5DC, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomCacheNetworkImage(
                img: AppStrings.userNetworkImg,
                shape: ImageShape.circle,
                size: 50.w,
              ),
              xWidth(12.spMin),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        textTitle(
                          title: name,
                          size: 20,
                          color: AppColors.black0A0A0A,
                          fontWeight: FontWeight.w500,
                        ),
                        Spacer(),
                        AppAssets.iconsBookmark.svg(width: 14, height: 18),
                      ],
                    ),
                    yHeight(4.spMin),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        xWidth(4.spMin),
                        textTitle(
                          title: '$rating',
                          size: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black0A0A0A,
                        ),
                        xWidth(4.spMin),
                        textTitle(
                          title: '($reviews reviews)',
                          size: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        xWidth(8.spMin),
                        Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.darkGrey515D6C,
                            shape: BoxShape.circle,
                          ),
                        ),
                        xWidth(8.spMin),
                        textTitle(
                          title: category,
                          size: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black0A0A0A,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          yHeight(12.spMin),
          textTitle(
            title: description,
            size: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.darkGrey515D6C,
          ),
        ],
      ),
    );
  }
}

AppText textTitle({
  String? title,
  double? size,
  String? fontFamily,
  FontWeight? fontWeight,
  dynamic color,
}) {
  return AppText(
    text: title!,
    textSize: size ?? 16.spMin,
    fontFamily: fontFamily ?? AppStrings.fontFamilyRocGrotesk,
    fontWeight: fontWeight ?? FontWeight.w500,
    color: color ?? AppColors.darkGrey515D6C,
  );
}
