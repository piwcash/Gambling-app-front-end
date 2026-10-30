import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/common/storage/user_storage.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/home/home_controller.dart';
import 'package:sportbetting/app/modules/more/screen/more_controller.dart';
import 'package:sportbetting/app/modules/select_interface/select_interface_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import 'custom_cache_networking_image.dart';

class HomeHeader extends StatelessWidget {
  final String userName;
  final String subtitle;
  final VoidCallback? onVoteTap;

  const HomeHeader({
    super.key,
    required this.userName,
    required this.subtitle,
    this.onVoteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        (UserStorage.getUser()?.data?.profilePhoto != null)
            ? CustomCacheNetworkImage(
                img:
                    "${Constants.profilePhotoPathUrl}${UserStorage.getUser()?.data?.profilePhoto ?? ""}",
                width: 50,
                height: 50,
                borderRadius: 25,
                fit: BoxFit.contain,
              )
            : Image.asset(
                AppAssets.imagesUserPhoto,
                width: 50,
                height: 50,
                fit: BoxFit.contain,
              ),
        xWidth(8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: 'Hi, $userName 👋',
                textSize: 20.spMin,
                color: AppColors.whiteFCFDFD,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              AppText(
                text: subtitle,
                color: AppColors.grey929292,
                fontFamily: AppStrings.fontFamilyManrope,
                textSize: 14.spMin,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ),
        if (Storage.getValue<String>(
              SelectInterfaceController.selectedInterfaceKey,
            ) ==
            'Agent')
          InkWell(
            onTap: () async {
              final controller = Get.isRegistered<HomeController>()
                  ? Get.find<HomeController>()
                  : Get.put(HomeController());
              if (await controller.fetchNotes()) {
                Get.toNamed(Routes.NOTES);
              }
            },
            child: AppAssets.iconsFileText
                .svg(width: 20.r)
                .paddingSymmetric(horizontal: 10.r),
          ),

        GestureDetector(
          onTap: () {
            final controller = Get.isRegistered<HomeController>()
                ? Get.find<HomeController>()
                : Get.put(HomeController());
            controller.fetchTransaction();
          },
          child: GetBuilder<MoreController>(
            builder: (controller) {
              final tokens = controller.profileModel?.data?.tokens?.trim();
              return _VoteCountBadge(
                votes: (tokens == null || tokens.isEmpty) ? '0' : tokens,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _VoteCountBadge extends StatelessWidget {
  final String votes;

  const _VoteCountBadge({required this.votes});

  String get _displayVotes {
    if (votes.length <= 4) return votes;
    return '${votes.substring(0, 4)}..';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      height: 40.h,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.white.withValues(alpha: 0.10),
            AppColors.white.withValues(alpha: 0.20),
            AppColors.white.withValues(alpha: 0.10),
          ],
        ),
        borderRadius: BorderRadius.circular(28.r),
        border: Border.all(
          color: AppColors.redFF2C32.withValues(alpha: 0.38),
          width: 2,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppAssets.iconsCoin.svg(),
          xWidth(5.w),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: _displayVotes,
                maxlines: 1,
                textSize: 18.spMin,
                fontWeight: FontWeight.w700,
                color: AppColors.whiteFCFDFD,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              AppText(
                text: 'Votes',
                textSize: 12.spMin,
                fontWeight: FontWeight.w400,
                color: AppColors.grey929292,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
