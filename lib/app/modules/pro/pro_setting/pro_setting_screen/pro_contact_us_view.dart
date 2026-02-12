import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_controller.dart';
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
    var controller = Get.put(ProSettingController());
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.contactUs),
      body: SingleChildScrollView(
        child: Form(
          key: controller.contactUsFormKey,
          child: Column(
            children: [
              Center(child: AppAssets.iconsContactUs.svg()),
              yHeight(15.spMin),
              // Enter email
              CustomTitleTextfieldWidget(
                controller: controller.emaiCtr,
                title: AppStrings.email,
                readOnly: true,
                hintText: AppStrings.enterEmailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email is required';
                  }
                  if (!GetUtils.isEmail(value)) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),
              // Subject
              CustomTitleTextfieldWidget(
                controller: controller.subjectCtr,
                title: AppStrings.subject,
                hintText: AppStrings.enterSubject,
                maxLength: 50,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Subject is required';
                  }
                  return null;
                },
              ),
              // Message
              CustomTitleTextfieldWidget(
                controller: controller.messageCtr,
                title: AppStrings.message,
                hintText: AppStrings.enterMessage,
                maxLength: 200,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Message is required';
                  }
                  return null;
                },
              ),
              yHeight(5.spMin),
              // Submit
              CustomButton(
                title: AppStrings.submit,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                textSize: 18.spMin,
                textFontWeight: FontWeight.w500,
                onTap: () {
                  if (controller.contactUsValidation()) {
                    controller.contactUsCall();
                  }
                },
              ),
            ],
          ).paddingSymmetric(horizontal: 18),
        ),
      ),
    );
  }
}
