import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constants/app_colors.dart';
import '../../../widgets/common_back_app_bar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/title_textfield_widget.dart';

class ProContactUsView extends StatelessWidget {
  const ProContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.contactUs),
      body: Column(
        children: [
          Center(child: AppAssets.iconsContactUs.svg()),
          yHeight(15.spMin),
          // Enter email
          CustomTitleTextfieldWidget(
            controller: TextEditingController(),
            title: AppStrings.email,
            hintText: AppStrings.enterEmailAddress,
          ),
          // Subject
          CustomTitleTextfieldWidget(
            controller: TextEditingController(),
            title: AppStrings.subject,
            hintText: AppStrings.enterSubject,
          ),
          // Message
          CustomTitleTextfieldWidget(
            controller: TextEditingController(),
            title: AppStrings.message,
            hintText: AppStrings.enterMessage,
          ),
          yHeight(5.spMin),
          // Submit
          CustomButton(
            title: AppStrings.submit,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            textSize: 18.spMin,
            textFontWeight: FontWeight.w500,
          ),
        ],
      ).paddingSymmetric(horizontal: 18),
    );
  }
}
