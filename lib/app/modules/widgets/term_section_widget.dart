import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/widgets/custom_check_box_richtext.dart';
import 'package:capturepro/app/modules/widgets/custom_check_box_tile.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

class TermsSection extends StatefulWidget {
  const TermsSection({super.key});

  @override
  State<TermsSection> createState() => _TermsSectionState();
}

class _TermsSectionState extends State<TermsSection> {
  bool acceptTerms = false;
  bool receiveEmails = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomCheckboxRichText(
          value: acceptTerms,
          onChanged: (val) {
            setState(() => acceptTerms = val);
          },
          textSpans: [
            TextSpan(
              text: 'I accept the ',
              style: TextStyle(
                color: AppColors.blue101828,
                fontWeight: FontWeight.w500,
                decorationColor: AppColors.blue101828,
                fontSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
              ),
            ),
            TextSpan(
              text: 'Terms and Conditions',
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

        const SizedBox(height: 12),
        CustomCheckboxTile(
          value: receiveEmails,
          onChanged: (val) {
            setState(() => receiveEmails = val);
          },
          text: 'I agree to receive email alerts and updates',
        ),
      ],
    );
  }
}
