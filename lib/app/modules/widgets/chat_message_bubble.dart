import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonChatBubble extends StatelessWidget {
  final bool isSender;
  final String? imagePath;

  const CommonChatBubble({super.key, required this.isSender, this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isSender
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: isSender
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.7,
              ),
              decoration: BoxDecoration(
                color: isSender
                    ? AppColors.yellowA65F00
                    : AppColors.whiteFFFFFF,
                border: Border.all(
                  color: AppColors.white99ABC6.withValues(alpha: .2),
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(13),
                  topRight: Radius.circular(13),
                  bottomLeft: Radius.circular(13),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (imagePath != null) ...{
                    CustomCacheNetworkImage(
                      borderRadius: 12,
                      img: AppStrings.userImageUrl,
                      fit: BoxFit.cover,
                      width: context.width * 0.7,
                      height: context.height * 0.2,
                    ),
                  } else ...{
                    AppText(
                      text: isSender
                          ? "I need help fixing a small plumbing issue in my kitchen."
                          : "You can share the details or a photo of the issue.",
                      textSize: 16.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: isSender ? AppColors.white : AppColors.blue030712,
                    ),
                  },
                ],
              ).paddingAll(imagePath != null ? 2 : 12),
            ),
            yHeight(5.spMin),
            if (isSender)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppAssets.iconsDoubleTick.svg(width: 14),
                  xWidth(4.spMin),
                  AppText(
                    text: "4:56 PM",
                    textSize: 12.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.blue4A5565,
                  ),
                ],
              ),
          ],
        ),
      ],
    ).paddingSymmetric(vertical: 8);
  }
}
