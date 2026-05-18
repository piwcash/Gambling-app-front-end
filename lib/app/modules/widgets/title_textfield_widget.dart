import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/context_extensions.dart';

class CustomTitleTextfieldWidget extends StatelessWidget {
  final String title;
  final String? hintText;
  final int? maxLines;
  final int? minLines;
  final double? borderRadius;
  final bool? hideTitle;
  final int? maxLength;
  final TextInputType? inputType;

  final String? Function(String?)? validator;

  final TextEditingController controller;
  final FocusNode? focusNode;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool? readOnly;
  final bool? isVisible;

  final void Function()? onTapSuffixIcon;
  final void Function()? onTapPreffixIcon;

  final void Function()? onTapOnTextfield;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;
  final bool unfocusOnTapOutside;

  const CustomTitleTextfieldWidget({
    super.key,
    required this.controller,
    this.focusNode,
    required this.title,
    this.suffixIcon,
    this.hideTitle,
    this.onTapSuffixIcon,
    this.onTapPreffixIcon,
    this.inputType,
    this.prefixIcon,
    this.maxLength,
    this.hintText,
    this.maxLines,
    this.minLines,
    this.readOnly,
    this.borderRadius,
    this.isVisible,
    this.validator,
    this.onTapOnTextfield,
    this.keyboardType,
    this.onChanged,
    this.unfocusOnTapOutside = true,
  });

  @override
  Widget build(BuildContext context) {
    final ValueChanged<String>? onChangedFn = onChanged;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: (hideTitle == true) ? 0 : context.height * .01,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hideTitle != true) ...[
            AppText(
              text: title,
              textSize: 16.spMin,
              fontWeight: FontWeight.w500,
              color: AppColors.blue101828,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
          ],
          CustomTextFieldWidget(
            onTap: onTapOnTextfield,
            readOnly: readOnly,
            keyboardType: keyboardType ?? TextInputType.text,
            onChanged: onChangedFn == null
                ? null
                : (String? value) => onChangedFn(value ?? ''),
            controller: controller,
            focusNode: focusNode,
            unfocusOnTapOutside: unfocusOnTapOutside,
            maxLines: maxLines,
            isObscure: isVisible,
            suffixIcon: suffixIcon,
            maxLength: maxLength,
            prefixIcon: prefixIcon,
            minLines: minLines,
            validator: validator,
            hintText: hintText,
            onTapOnSuffixIcon: onTapSuffixIcon,
            onTapOnPrefixIcon: onTapPreffixIcon,
          ),
        ],
      ),
    );
  }
}
