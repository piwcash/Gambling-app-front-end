import 'dart:io';

import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonChatBubble extends StatelessWidget {
  final bool isSender;
  final String? message;
  final String? imagePath;
  final String? localImagePath;
  final String? time;
  final bool isSending;

  const CommonChatBubble({
    super.key,
    required this.isSender,
    this.message,
    this.time,
    this.imagePath,
    this.localImagePath,
    this.isSending = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasImage = imagePath != null && imagePath!.isNotEmpty;
    final bool hasLocalImage =
        localImagePath != null && localImagePath!.isNotEmpty;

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
              constraints: BoxConstraints(maxWidth: context.width * 0.7),
              decoration: BoxDecoration(
                color: isSender
                    ? AppColors.yellowA65F00
                    : AppColors.whiteFFFFFF,
                border: Border.all(
                  color: AppColors.white99ABC6.withValues(alpha: .2),
                ),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(13),
                  topRight: const Radius.circular(13),
                  bottomLeft: isSender
                      ? const Radius.circular(13)
                      : Radius.zero,
                  bottomRight: isSender
                      ? Radius.zero
                      : const Radius.circular(13),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// IMAGE MESSAGE
                  if (hasImage || hasLocalImage)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (hasLocalImage)
                            Image.file(
                              File(localImagePath!),
                              fit: BoxFit.cover,
                              width: context.width * 0.7,
                              height: context.height * 0.2,
                            )
                          else
                            CustomCacheNetworkImage(
                              borderRadius: 12,
                              img: "${Constants.profileFilePathUrl}/$imagePath",
                              fit: BoxFit.cover,
                              width: context.width * 0.7,
                              height: context.height * 0.2,
                            ),
                          if (isSending)
                            Positioned.fill(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: AppColors.black.withValues(alpha: .28),
                                ),
                                child: const Center(
                                  child: SizedBox(
                                    width: 28,
                                    height: 28,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.4,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                  /// TEXT MESSAGE
                  if (!hasImage && !hasLocalImage)
                    AppText(
                      text: message ?? "",
                      textSize: 16.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: isSender ? AppColors.white : AppColors.blue030712,
                    ),
                ],
              ).paddingAll((hasImage || hasLocalImage) ? 2 : 12),
            ),
            yHeight(5.spMin),
            if (isSender)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isSending)
                    SizedBox(
                      width: 12,
                      height: 12,
                      child: CircularProgressIndicator(
                        strokeWidth: 1.8,
                        color: AppColors.blue4A5565,
                      ),
                    )
                  else
                    AppAssets.iconsDoubleTick.svg(width: 14),
                  xWidth(4.spMin),
                  AppText(
                    text: formatChatTime(time),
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
