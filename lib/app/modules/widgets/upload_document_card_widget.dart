import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_svg/svg.dart';

class UploadDocumentCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final IconData icon;

  const UploadDocumentCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.icon = Icons.upload_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          radius: const Radius.circular(12),
          color: AppColors.grey99A1AF,
          strokeWidth: 1,
          padding: EdgeInsets.all(16),
          dashPattern: [5, 5],

          stackFit: StackFit.passthrough,
        ),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppAssets.iconsUpload.svg(),
              10.verticalSpace,
              AppText(
                text: title,
                textSize: 16.spMin,
                fontWeight: FontWeight.w400,
                color: AppColors.black364153,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                textAlign: TextAlign.center,
              ),
              10.verticalSpace,
              AppText(
                text: subtitle,
                textSize: 16.spMin,
                fontWeight: FontWeight.w400,
                color: AppColors.grey6A7282,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
