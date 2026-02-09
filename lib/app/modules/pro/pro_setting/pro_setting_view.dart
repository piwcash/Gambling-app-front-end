import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/util/exports.dart';
import '../../customer/widgets/customer_dashboard_header.dart';
import '../../widgets/common_setting_card.dart';
import 'pro_setting_controller.dart';

class ProSettingView extends GetView<ProSettingController> {
  const ProSettingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomerDashboardHeader(isMoreView: true),
              yHeight(10.h),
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
                            text: "sarahjohnson@gmail.com",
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
              yHeight(30.h),
              // setting listing
              // PAYMENT AND TRANSACTION
              itemList(
                icon: AppAssets.iconsCreditCard.svg(),
                title: AppStrings.payementTransection,
                onTap: () => Get.toNamed(Routes.PAYMENT_TRANSACTION),
              ),
              yHeight(10.h),
              // Checking customer OR pro interfaces
              if (Storage.getValue(Constants.role) == Roles.customer.name) ...{
                // COMMUNITY
                itemList(
                  icon: AppAssets.iconsCommunity.svg(),
                  title: AppStrings.community,
                  onTap: () => Get.toNamed(Routes.COMMUNITY),
                ),
                yHeight(10.h),
                // AGREEMENT
                itemList(
                  icon: AppAssets.iconsIconAgreement.svg(),
                  title: AppStrings.agreement,
                  onTap: () => Get.toNamed(Routes.PRO_FAQ),
                ),
              } else ...{
                // ASK QUESTION
                itemList(
                  icon: AppAssets.iconsFileQuestionMark.svg(),
                  title: AppStrings.askQuestion,
                  onTap: () => Get.toNamed(Routes.PRO_FAQ),
                ),
              },

              yHeight(10.h),
              // CHANGES PASSWORD
              itemList(
                icon: AppAssets.iconsLockKeyhole.svg(),
                title: AppStrings.changePassword,
                onTap: () => Get.toNamed(Routes.PRO_CHANGE_PASSWORD),
              ),
              yHeight(10.h),
              // CONTACT US
              itemList(
                icon: AppAssets.iconsContact.svg(),
                title: AppStrings.contactUs,
                onTap: () => Get.toNamed(Routes.PRO_CONTACTUS),
              ),
              yHeight(10.h),
              // PRIVACY
              itemList(
                icon: AppAssets.iconsShieldCheck.svg(),
                title: AppStrings.privacyPolicy,
              ),
              yHeight(10.h),
              // TERMS AND CONDITION
              itemList(
                icon: AppAssets.iconsFileText.svg(),
                title: AppStrings.termsAndConditions,
              ),
              yHeight(10.h),
              if (Storage.getValue(Constants.role) == Roles.customer.name) ...{
                // BADGES
                itemList(
                  icon: AppAssets.iconsAward.svg(),
                  title: AppStrings.badges,
                ),
                yHeight(10.h),
              },
              // LOGOUT
              itemList(
                icon: AppAssets.iconsLogOut.svg(),
                title: AppStrings.logouts,
              ),
            ],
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
