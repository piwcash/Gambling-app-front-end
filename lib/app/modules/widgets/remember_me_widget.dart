import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';

class RememberMeWidget extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onForgot;

  const RememberMeWidget({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onForgot,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Transform.translate(
          offset: const Offset(-6, 0), // tweak -4 to -8 if needed
          child: Theme(
            data: Theme.of(context).copyWith(
              checkboxTheme: const CheckboxThemeData(
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
              ),
            ),
            child: Checkbox(
              value: value,
              onChanged: onChanged,
              checkColor: AppColors.black,
              fillColor: WidgetStateProperty.all(AppColors.yellowFDC700),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
        // const Text("Remember me"),
        AppText(
          text: AppStrings.rememberMe,
          textSize: 16.spMin,
          fontWeight: FontWeight.w500,
          color: AppColors.black262626,
        ),
        const Spacer(),
        GestureDetector(
          onTap: onForgot,
          child: AppText(
            text: AppStrings.forgotPswd,
            textSize: 16.spMin,
            fontWeight: FontWeight.w500,
            color: AppColors.yellowA65F00,
            underline: true,
            underlineColor: AppColors.yellowA65F00,
          ),
        ),
      ],
    );
  }
}
