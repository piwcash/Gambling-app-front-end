import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/utils.dart';
import '../../../widgets/custom_cache_network_image_widget.dart';

class ChatListItem extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String lastMessage;
  final String time;
  final String? unreadCount;
  final bool isOnline;
  final VoidCallback? onTap;
  final String? messageType;

  const ChatListItem({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.lastMessage,
    required this.time,
    this.unreadCount,
    this.messageType,
    this.onTap,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        child: Row(
          children: [
            /// Avatar
            Stack(
              children: [
                CustomCacheNetworkImage(
                  img: imageUrl == ""
                      ? ""
                      : "${Constants.profilePhotoPathUrl}/$imageUrl",
                  shape: ImageShape.circle,
                  size: 45.w,
                ),
                if (isOnline)
                  Positioned(
                    bottom: 1,
                    right: 8,
                    child: AppAssets.iconsOnline.svg(width: 7),
                  ),
              ],
            ),

            xWidth(13.spMin),

            /// Name & Message
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: name.capitalize ?? "",
                  textSize: 16.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blue030712,
                ),
                yHeight(6.spMin),
                if (messageType == "text") ...{
                  AppText(
                    text: lastMessage,
                    textSize: 14.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.blue4A5565,
                  ),
                } else ...{
                  Icon(Icons.image, size: 18.w),
                },
              ],
            ),
            const Spacer(),

            /// Unread & Time
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (unreadCount != "0")
                  Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: AppColors.blue3288DE,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: AppText(
                      text: unreadCount!.toString(),
                      textSize: 12.spMin,
                      fontFamily: AppStrings.fontFamilyUrbanist,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                yHeight(6.spMin),
                AppText(
                  text: time,
                  textSize: 12.spMin,
                  fontFamily: AppStrings.fontFamilyUrbanist,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey6A7282,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
