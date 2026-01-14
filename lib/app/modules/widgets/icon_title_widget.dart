import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';

class IconTitleWidget extends StatelessWidget {
  final String icon;
  final String title;
  const IconTitleWidget({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        icon.svg(),
        5.horizontalSpace,
        Flexible(
          child: AppText(
            text: title,
            textSize: 14.spMin,
            fontWeight: FontWeight.w400,
            color: AppColors.blue4A5565,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
          ),
        ),
      ],
    );
  }
}
