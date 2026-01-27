import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import '../../common/util/exports.dart';

class CommonCardScrollable extends StatelessWidget {
  final String title;
  final String amount;
  final String subtitle;
  final Widget icon;
  final double width;

  const CommonCardScrollable({
    super.key,
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.icon,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 0.5,
      shadowColor: AppColors.black,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.whiteE9ECED, width: 0),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            icon,
            xWidth(15.spMin),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  text: title,
                  textSize: 16.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.darkGrey515D6C,
                ),
                yHeight(5.spMin),
                AppText(
                  text: amount,
                  textSize: 20.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
                yHeight(5.spMin),
                AppText(
                  text: subtitle,
                  textSize: 16.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.darkGrey515D6C,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
