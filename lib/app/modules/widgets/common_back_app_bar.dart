import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../common/util/exports.dart';
import '../../constants/app_assets.dart';
import 'custom_cache_network_image_widget.dart';

class CommonBackAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final bool showBack;

  const CommonBackAppBar({
    super.key,
    required this.title,
    this.onBack,
    this.actions,
    this.backgroundColor,
    this.showBack = true,
    bool? centerTitle,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: backgroundColor ?? AppColors.white,
      centerTitle: true,
      leading: showBack
          ? IconButton(
              onPressed: onBack ?? () => Get.back(),
              icon: AppAssets.iconsArrowLeft.svg(),
            )
          : null,
      title: AppText(
        text: title,
        textSize: 22.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: AppColors.blue030712,
      ),

      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// CHAT APPBAR SECTION
class CommonChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final bool showBack;
  final String? profile;

  const CommonChatAppBar({
    super.key,
    required this.title,
    this.onBack,
    this.actions,
    this.backgroundColor,
    this.showBack = true,
    this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      titleSpacing: 13,
      automaticallyImplyLeading: false,
      backgroundColor: backgroundColor ?? AppColors.white,
      title: Row(
        children: [
          if (showBack)
            GestureDetector(
              onTap: onBack ?? () => Get.back(),
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: AppAssets.iconsArrowLeft.svg(),
              ),
            ),

          CustomCacheNetworkImage(
            img: (profile == null || profile!.isEmpty)
                ? ""
                : "${Constants.profilePhotoPathUrl}/$profile",
            shape: ImageShape.circle,
            size: 40.w,
          ),
          xWidth(12.spMin),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppText(
                text: title,
                textSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.blue030712,
              ),
              Row(
                children: [
                  AppAssets.iconsOnline.svg(),
                  xWidth(3.spMin),
                  AppText(
                    text: 'Online',
                    textSize: 12.spMin,
                    fontFamily: AppStrings.fontFamilyUrbanist,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey6A7282,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
