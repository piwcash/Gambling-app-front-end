import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextFieldWidget extends StatelessWidget {
  final String? labelText, hintText;
  final EdgeInsets? padding;
  final EdgeInsets? contentPadding;
  final String? initialValue, prefixText, suffixText;
  final Widget? prefixIcon, suffixIcon;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String?>? onChanged, onSaved;
  final int? maxLength, maxLines;
  final int? minLines;
  final bool? readOnly;
  final List<TextInputFormatter>? inputFormatters;

  final bool addHint, enabled;
  final bool? isDense;
  final bool? isObscure;
  final String? Function(String?)? validator;

  final VoidCallback? onTapOnSuffixIcon;
  final VoidCallback? onTapOnPrefixIcon;

  final Function()? onTap;
  final InputBorder? border;
  final BorderRadius borderRadius;
  final InputBorder? enableBorder;
  final InputBorder? focusBorder;
  final AutovalidateMode autovalidateMode;
  final BoxConstraints? suffixIconConstraints;
  final EdgeInsets? prefixIconPadding;
  final Color? fillColor;
  final Color? textColor;
  final TextStyle? hintStyle;
  final TextAlign? textAlign;
  final bool isDisable;
  final bool unfocusOnTapOutside;

  const CustomTextFieldWidget({
    super.key,
    this.labelText,
    this.enableBorder,
    this.focusBorder,
    this.onTapOnPrefixIcon,
    this.contentPadding,
    this.padding,
    this.hintText,
    this.validator,
    this.controller,
    this.focusNode,
    this.prefixIcon,
    this.suffixIcon,
    this.isDisable = false,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.onSaved,
    this.maxLength,
    this.maxLines,
    this.minLines = 1,
    this.initialValue,
    this.readOnly,
    this.onTap,
    this.border,
    this.enabled = true,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.addHint = false,
    this.suffixIconConstraints,
    this.prefixText,
    this.suffixText,
    this.isDense,
    this.prefixIconPadding,
    this.fillColor,
    this.textColor,
    this.hintStyle,
    this.inputFormatters,
    this.onTapOnSuffixIcon,
    this.isObscure,
    this.textAlign,
    this.unfocusOnTapOutside = true,

    this.borderRadius = const BorderRadius.all(Radius.circular(10.0)),
  });

  @override
  Widget build(BuildContext context) {
    // final textStyle = AppTextStyle.libre24w700White.copyWith(
    //   color: AppColors.mineShaft,
    //   fontSize: Dimens.fontSize15,
    // );

    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(vertical: 10.0),
      child: Opacity(
        opacity: isDisable ? 0.3 : 1.0,
        child: TextFormField(
          validator: validator,
          textAlign: textAlign ?? TextAlign.start,
          obscureText: isObscure ?? false,
          onTapOutside: unfocusOnTapOutside
              ? (event) {
                  FocusScope.of(context).unfocus();
                }
              : null,
          onTap: onTap,
          readOnly: readOnly ?? false,
          autofocus: false,
          initialValue: initialValue,
          keyboardType: keyboardType,
          autovalidateMode: autovalidateMode,
          controller: controller,
          focusNode: focusNode,
          onChanged: onChanged,

          minLines: isObscure ?? false ? 1 : minLines,
          maxLines: isObscure ?? false ? 1 : maxLines,
          onSaved: onSaved,
          enabled: enabled,
          inputFormatters:
              inputFormatters ??
              (maxLength == null
                  ? null
                  : [
                      LengthLimitingTextInputFormatter(maxLength),
                      if (keyboardType == TextInputType.number)
                        FilteringTextInputFormatter.digitsOnly,
                    ]),
          decoration: InputDecoration(
            errorMaxLines: 2,
            contentPadding:
                contentPadding ??
                const EdgeInsets.symmetric(
                  vertical: 15.0,
                  horizontal: 15.0,
                ), // Adjust the vertical padding as needed
            fillColor: fillColor ?? AppColors.white,
            filled: true,
            isDense: isDense,
            errorStyle: TextStyle(
              fontSize: 12.spMin,
              fontWeight: FontWeight.w400,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
            border:
                border ??
                OutlineInputBorder(
                  gapPadding: 0,
                  borderSide: BorderSide(color: AppColors.greyE5E7EB),
                  borderRadius: borderRadius,
                ),
            enabledBorder:
                enableBorder ??
                OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.greyE5E7EB),
                  borderRadius: borderRadius,
                ),
            focusedBorder:
                focusBorder ??
                OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.greyE5E7EB),
                  borderRadius: borderRadius,
                ),
            // alignLabelWithHint: maxLines == null,
            labelText: addHint
                ? null
                // ignore: dead_code
                : ((controller?.text != null || !false) ? labelText : null),
            hintText: hintText,
            hintStyle:
                hintStyle ??
                TextStyle(
                  color: AppColors.grey6A7282,
                  fontSize: 16.spMin,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                ),
            prefixIconConstraints: const BoxConstraints(
              maxHeight: 60,
              maxWidth: 60,
            ),

            prefixIcon: prefixIcon == null
                ? null
                : GestureDetector(
                    onTap: onTapOnPrefixIcon ?? () {},
                    child: Padding(
                      padding:
                          prefixIconPadding ??
                          const EdgeInsets.symmetric(horizontal: 12),
                      child: prefixIcon,
                    ),
                  ),
            prefixText: prefixText,
            suffixText: suffixText,
            // prefixStyle: textStyle,
            // suffixStyle: textStyle,
            suffixIcon: suffixIcon == null
                ? null
                : GestureDetector(
                    onTap: onTapOnSuffixIcon ?? () {},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      child: suffixIcon,
                    ),
                  ),
            suffixIconConstraints:
                suffixIconConstraints ??
                const BoxConstraints(maxHeight: 40, maxWidth: 40),
          ),
          style: TextStyle(color: textColor ?? AppColors.black),
        ),
      ),
    );
  }
}
