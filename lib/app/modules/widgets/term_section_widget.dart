import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/signup/signup_controller.dart';
import 'package:capturepro/app/modules/widgets/custom_check_box_richtext.dart';
import 'package:capturepro/app/modules/widgets/custom_check_box_tile.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class TermsSection extends StatefulWidget {
  const TermsSection({super.key});

  @override
  State<TermsSection> createState() => _TermsSectionState();
}

class _TermsSectionState extends State<TermsSection> {
  final SignupController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomCheckboxRichText(
          value: controller.acceptTerms,
          onChanged: (val) {
            setState(() => controller.acceptTerms = val);
          },
          textSpans: [
            TextSpan(
              text: AppStrings.iAcceptThe,
              style: TextStyle(
                color: AppColors.blue101828,
                fontWeight: FontWeight.w500,
                decorationColor: AppColors.blue101828,
                fontSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
              ),
            ),

            TextSpan(
              text: AppStrings.termsAndConditions,
              style: TextStyle(
                color: AppColors.yellowA65F00,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.yellowA65F00,
                fontSize: 16.spMin,

                fontFamily: AppStrings.fontFamilyRocGrotesk,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  // Navigate to Terms & Conditions page
                },
            ),
          ],
        ),

        10.verticalSpace,
        CustomCheckboxTile(
          value: controller.receiveEmails,
          onChanged: (val) {
            setState(() => controller.receiveEmails = val);
          },
          text: AppStrings.iAgreeToReceive,
        ),
      ],
    );
  }
}
