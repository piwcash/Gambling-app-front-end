import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/widgets.dart';

class OnboardTitleSubtitleWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const OnboardTitleSubtitleWidget({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AppText(
          text: title,
          textSize: 24.spMin,
          fontWeight: FontWeight.w600,
          color: AppColors.blue101828,
          fontFamily: AppStrings.fontFamilySFPro,
        ),
        10.verticalSpace,
        AppText(
          textAlign: TextAlign.center,
          text: subtitle,
          textSize: 16.spMin,
          fontWeight: FontWeight.w400,
          lineHeight: 1.2,
          fontFamily: AppStrings.fontFamilyRocGrotesk,

          color: AppColors.blue4A5565,
        ),
      ],
    );
  }
}
