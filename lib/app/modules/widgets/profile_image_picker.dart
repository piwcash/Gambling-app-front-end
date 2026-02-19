import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/context_extensions.dart';

class ProfileImagePicker extends StatelessWidget {
  final VoidCallback onTap;
  final ImageProvider? image;

  const ProfileImagePicker({super.key, required this.onTap, this.image});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        // alignment: Alignment.center,
        children: [
          // Avatar
          Container(
            height: context.width * .3,
            width: context.width * .3,
            decoration: BoxDecoration(
              color: AppColors.greyF5F5F5,                      
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.greyE5E5E5, width: 1),
            ),
            child: ClipOval(
              child: image != null
                  ? Image(image: image!, fit: BoxFit.cover)
                  : Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: AppAssets.iconsDummyImg.svg(),
                    ),
            ),
          ),

          // Upload Icon
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(6.dm),
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: AppAssets.iconsIcUpload.svg(),
            ),
          ),
        ],
      ),
    );
  }
}
