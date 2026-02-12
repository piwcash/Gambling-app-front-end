import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/modules/widgets/profile_shimmer.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/util/exports.dart';
import '../../customer/widgets/customer_dashboard_header.dart';
import '../../widgets/common_setting_card.dart';
import 'customer_more_controller.dart';

class CustomerMoreView extends GetView<CustomerMoreController> {
  const CustomerMoreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: GetBuilder<CustomerMoreController>(
            init: CustomerMoreController(),
            builder: (controller) {
              return Column(
                children: [
                  CustomerDashboardHeader(isMoreView: true),
                  yHeight(10.h),
                  if (controller.isLoadProfile) ...{
                    ProfileShimmer(),
                  } else ...{
                    // profiles screen
                    InkWell(
                      onTap: () => Get.toNamed(Routes.PRO_PROFILE_MANAGEMENT),
                      child: CommonMaterialCard(
                        child: Row(
                          children: [
                            CustomCacheNetworkImage(
                              img: AppStrings.userNetworkImg,
                              shape: ImageShape.circle,
                              size: 50.w,
                            ),
                            xWidth(10.spMin),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  text: "Sarah Johnson",
                                  textSize: 18.spMin,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.blue101828,
                                ),
                                yHeight(5.spMin),
                                AppText(
                                  text:
                                      (controller.profileModel?.data?.email) ??
                                      "",
                                  textSize: 14.spMin,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey6A7282,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ).paddingSymmetric(horizontal: 15),
                    ),
                  },
                  yHeight(30.h),
                  // setting listing
                  itemList(
                    icon: AppAssets.iconsCreditCard.svg(),
                    title: AppStrings.payementTransection,
                    onTap: () => Get.toNamed(Routes.PAYMENT_TRANSACTION),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsCommunity.svg(),
                    title: AppStrings.community,
                    onTap: () => Get.toNamed(Routes.COMMUNITY),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsLockKeyhole.svg(),
                    title: AppStrings.changePassword,
                    onTap: () => Get.toNamed(Routes.PRO_CHANGE_PASSWORD),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsContact.svg(),
                    title: AppStrings.contactUs,
                    onTap: () => Get.toNamed(Routes.PRO_CONTACTUS),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsShieldCheck.svg(),
                    title: AppStrings.privacyPolicy,
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsFileText.svg(),
                    title: AppStrings.termsAndConditions,
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsFileText.svg(),
                    title: AppStrings.Subscription,
                    onTap: () => Get.toNamed(Routes.SUBSCRIPTION_PLAN),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsAwards.svg(),
                    title: AppStrings.badges,
                    onTap: () => Get.toNamed(Routes.CUSTOMER_BADGE),
                  ).paddingSymmetric(horizontal: 15),

                  yHeight(30.h),
                  // setting listing
                  itemList(
                    icon: AppAssets.iconsCreditCard.svg(),
                    title: AppStrings.payementTransection,
                    onTap: () =>
                        Get.toNamed(Routes.CUSTOMER_PAYMENT_TRANSACTION),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsFileQuestionMark.svg(),
                    title: AppStrings.askQuestion,
                    onTap: () => Get.toNamed(Routes.PRO_FAQ),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsCommunity.svg(),
                    title: AppStrings.community,
                    onTap: () => Get.toNamed(Routes.COMMUNITY),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsLockKeyhole.svg(),
                    title: AppStrings.changePassword,
                    onTap: () => Get.toNamed(Routes.PRO_CHANGE_PASSWORD),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsContact.svg(),
                    title: AppStrings.contactUs,
                    onTap: () => Get.toNamed(Routes.PRO_CONTACTUS),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsShieldCheck.svg(),
                    title: AppStrings.privacyPolicy,
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsFileText.svg(),
                    title: AppStrings.termsAndConditions,
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsFileText.svg(),
                    title: AppStrings.Subscription,
                    onTap: () => Get.toNamed(Routes.SUBSCRIPTION_PLAN),
                  ),
                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsAwards.svg(),
                    title: AppStrings.badges,
                    onTap: () => Get.toNamed(Routes.CUSTOMER_BADGE),
                  ),

                  yHeight(10.h),
                  itemList(
                    icon: AppAssets.iconsLogOut.svg(),
                    title: AppStrings.logouts,
                    onTap: () => controller.logOutApi(),
                  ),
                  yHeight(10.h),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

Widget itemList({String? title, Widget? icon, VoidCallback? onTap}) {
  return GestureDetector(
    onTap: onTap ?? () {},
    child: CommonMaterialCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          icon!,
          const SizedBox(width: 8),
          AppText(
            text: title ?? "",
            textSize: 16.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.blue101828,
          ),
        ],
      ),
    ).paddingSymmetric(horizontal: 15),
  );
}
