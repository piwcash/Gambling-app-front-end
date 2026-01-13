import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_text_field.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_utils/src/extensions/context_extensions.dart';

class CustomTitleTextfieldWidget extends StatelessWidget {
  final String title;
  final String? hintText;
  final int? maxLines;
  final int? minLines;
  final double? borderRadius;
  // ✅ NEW
  final String? Function(String?)? validator;

  final TextEditingController controller;
  final Widget? suffixIcon;
  final bool? readOnly;
  final bool? isVisible;

  final void Function()? onTapSuffixIcon;
  final void Function()? onTapOnTextfield;

  const CustomTitleTextfieldWidget({
    super.key,
    required this.controller,
    required this.title,
    this.suffixIcon,
    this.onTapSuffixIcon,
    this.hintText,
    this.maxLines,
    this.minLines,
    this.readOnly,
    this.borderRadius,
    this.isVisible,
    this.validator,
    this.onTapOnTextfield,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.height * .01),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: title,
            textSize: 16.spMin,
            fontWeight: FontWeight.w500,
            color: AppColors.blue101828,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
          ),
          5.verticalSpace,
          CustomTextFieldWidget(
            onTap: onTapOnTextfield,
            readOnly: readOnly,
            // enableBorderRadius: borderRadius,
            controller: controller,
            maxLines: maxLines,
            isObscure: isVisible,
            suffixIcon: suffixIcon,

            minLines: minLines,
            validator: validator,
            hintText: hintText,
            onTapOnSuffixIcon: onTapSuffixIcon,
          ),
        ],
      ),
    );
  }
}
