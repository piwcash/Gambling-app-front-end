import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/icon_title_widget.dart';
import 'package:capturepro/app/modules/widgets/section_container.dart';
import 'package:flutter/material.dart';

class ProfileSectionWidget extends StatelessWidget {
  final String name;
  final String phone;
  final String experience;
  final String bio;

  final String email;
  final String imageUrl;
  final VoidCallback onEdit;

  const ProfileSectionWidget({
    super.key,
    required this.name,
    required this.email,
    required this.imageUrl,
    required this.onEdit,
    required this.phone,
    required this.experience,
    required this.bio,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: AppStrings.accountInfo,
      onEdit: onEdit,
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(radius: 24, backgroundImage: NetworkImage(imageUrl)),
              10.horizontalSpace,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: name,
                    textSize: 18.spMin,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blue101828,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                  ),
                  3.verticalSpace,
                  AppText(
                    text: email,
                    textSize: 14.spMin,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey6A7282,
                  ),
                ],
              ),
            ],
          ),
          10.verticalSpace,
          //PHONE
          IconTitleWidget(icon: AppAssets.iconsPhoneCall2, title: phone),
          10.verticalSpace,

          //EXPERIENCE
          IconTitleWidget(
            icon: AppAssets.iconsBriefcaseBusinessbrown,
            title: experience,
          ),
          10.verticalSpace,

          //BIO
          IconTitleWidget(icon: AppAssets.iconsFileUser, title: bio),
        ],
      ),
    );
  }
}
