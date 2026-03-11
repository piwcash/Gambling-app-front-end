import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../common/util/exports.dart';
import '../../constants/app_colors.dart';

class CustomTextFieldWidget extends StatelessWidget {
  final String? labelText, hintText;
  final EdgeInsets? padding;
  final EdgeInsets? contentPadding;
  final String? initialValue, prefixText, suffixText;
  final Widget? prefixIcon, suffixIcon;
  final TextInputType keyboardType;
  final TextEditingController? controller;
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

    this.borderRadius = const BorderRadius.all(Radius.circular(10.0)),
  });



  @override
  Widget build(BuildContext context) {
    // Force selection colors for THIS field (even if some parent theme overrides it)
    final themedContext = Theme.of(context).copyWith(
      textSelectionTheme: const TextSelectionThemeData(
        selectionColor: Color(0xFF90CAF9), // light blue highlight
        cursorColor: Colors.blue,
        selectionHandleColor: Colors.blue,
      ),
    );

    return Theme(
      data: themedContext,
      child: Padding(
        padding: padding ?? const EdgeInsets.symmetric(vertical: 10.0),
        child: Opacity(
          opacity: isDisable ? 0.3 : 1.0,
          child: TextFormField(
            validator: validator,
            textAlign: textAlign ?? TextAlign.start,
            obscureText: isObscure ?? false,
            onTapOutside: (event) {
              FocusScope.of(context).unfocus();
            },
            onTap: onTap,
            readOnly: readOnly ?? false,
            autofocus: false,
            initialValue: initialValue,
            keyboardType: keyboardType,
            autovalidateMode: autovalidateMode,
            controller: controller,
            onChanged: onChanged,
            minLines: isObscure ?? false ? 1 : minLines,
            maxLines: isObscure ?? false ? 1 : maxLines,
            onSaved: onSaved,
            enabled: enabled,
            inputFormatters: inputFormatters ??
                (maxLength == null
                    ? null
                    : [
                  LengthLimitingTextInputFormatter(maxLength),
                  if (keyboardType == TextInputType.number)
                    FilteringTextInputFormatter.digitsOnly,
                ]),
            decoration: InputDecoration(
              errorMaxLines: 2,
              contentPadding: contentPadding ??
                  const EdgeInsets.symmetric(
                    vertical: 15.0,
                    horizontal: 15.0,
                  ),
              fillColor: fillColor ?? AppColors.white,
              filled: true,
              isDense: isDense,
              errorStyle: TextStyle(
                fontSize: 12.spMin,
                fontWeight: FontWeight.w400,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
              ),
              border: border ??
                  OutlineInputBorder(
                    gapPadding: 0,
                    borderSide: BorderSide(color: AppColors.greyE5E7EB),
                    borderRadius: borderRadius,
                  ),
              enabledBorder: enableBorder ??
                  OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.greyE5E7EB),
                    borderRadius: borderRadius,
                  ),
              focusedBorder: focusBorder ??
                  OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.greyE5E7EB),
                    borderRadius: borderRadius,
                  ),
              labelText: addHint ? null : labelText,
              hintText: hintText,
              hintStyle: hintStyle ??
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
                  : Padding(
                padding: prefixIconPadding ??
                    const EdgeInsets.symmetric(horizontal: 12),
                child: prefixIcon,
              ),
              prefixText: prefixText,
              suffixText: suffixText,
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
              suffixIconConstraints: suffixIconConstraints ??
                  const BoxConstraints(maxHeight: 40, maxWidth: 40),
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
        ),
      ),
    );
  }
}