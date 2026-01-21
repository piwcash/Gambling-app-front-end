import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/util/exports.dart';
import '../../constants/app_assets.dart';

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
