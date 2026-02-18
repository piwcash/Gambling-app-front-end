import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_text.dart';
import 'custom_button.dart';
import 'custom_text_field.dart';

class AddCardBottomSheet extends StatefulWidget {
  const AddCardBottomSheet({super.key});

  static Future<T?> show<T>(BuildContext context) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddCardBottomSheet(),
    );
  }

  @override
  State<AddCardBottomSheet> createState() => _AddCardBottomSheetState();
}

class _AddCardBottomSheetState extends State<AddCardBottomSheet> {
  final _formKey = GlobalKey<FormState>();

  final _cardNumberCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();

  @override
  void dispose() {
    _cardNumberCtrl.dispose();
    _expiryCtrl.dispose();
    _cvvCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  void _onAddCard() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    Navigator.pop(context, {
      'cardNumber': _cardNumberCtrl.text.trim(),
      'expiry': _expiryCtrl.text.trim(),
      'cvv': _cvvCtrl.text.trim(),
      'name': _nameCtrl.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Expanded(
                          child: AppText(
                            text: 'Add Credit/Debit Card',
                            textSize: 20.spMin,
                            fontFamily: AppStrings.fontFamilySFPro,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black,
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          borderRadius: BorderRadius.circular(999.r),
                          child: Padding(
                            padding: EdgeInsets.all(8.w),
                            child: Icon(
                              Icons.close,
                              size: 20.spMin,
                              color: AppColors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    AppText(
                      text: 'Enter your card details securely via Stripe',
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyChivo,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                    ),
                    SizedBox(height: 14.h),

                    // --- Card number (TITLE ABOVE FIELD) ---
                    _FieldTitle(title: 'Card number'),
                    CustomTextFieldWidget(
                      hintText: 'Enter card number',
                      controller: _cardNumberCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(19),
                        _CardNumberGroupingFormatter(),
                      ],
                      validator: (v) {
                        final raw = (v ?? '').replaceAll(' ', '').trim();
                        if (raw.isEmpty) return 'Card number is required';
                        if (raw.length < 12) return 'Enter a valid card number';
                        return null;
                      },
                    ),

                    // --- Expiry + CVV (TITLES ABOVE FIELDS) ---
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _FieldTitle(title: 'Expiry date'),
                              CustomTextFieldWidget(
                                hintText: 'MM/YY',
                                controller: _expiryCtrl,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(4),
                                  _ExpiryDateFormatter(),
                                ],
                                validator: (v) {
                                  final value = (v ?? '').trim();
                                  if (value.isEmpty) return 'Required';
                                  if (!RegExp(
                                    r'^\d{2}\/\d{2}$',
                                  ).hasMatch(value)) {
                                    return 'Invalid';
                                  }
                                  final mm = int.tryParse(
                                    value.substring(0, 2),
                                  );
                                  if (mm == null || mm < 1 || mm > 12)
                                    return 'Invalid';
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _FieldTitle(title: 'CVV'),
                              CustomTextFieldWidget(
                                hintText: 'Enter CVV',
                                controller: _cvvCtrl,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(4),
                                ],
                                validator: (v) {
                                  final value = (v ?? '').trim();
                                  if (value.isEmpty) return 'Required';
                                  if (value.length < 3) return 'Invalid';
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // --- Cardholder name (TITLE ABOVE FIELD) ---
                    _FieldTitle(title: 'Cardholder name'),
                    CustomTextFieldWidget(
                      hintText: 'Enter cardholder name',
                      controller: _nameCtrl,
                      keyboardType: TextInputType.name,
                      validator: (v) {
                        final value = (v ?? '').trim();
                        if (value.isEmpty) return 'Cardholder name is required';
                        return null;
                      },
                    ),

                    SizedBox(height: 14.h),

                    // Buttons
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 50.h,
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color: AppColors.grey6A7282.withValues(
                                      alpha: 0.25),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                              child: AppText(
                                text: 'Cancel',
                                textSize: 16.spMin,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w600,
                                color: AppColors.black,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: SizedBox(
                            height: 50.h,
                            child: CustomButton(
                              title: 'Add New Card',
                              backGroundColor: AppColors.yellowFDC700,
                              borderRadius: 12,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              textFontWeight: FontWeight.w600,
                              textSize: 16,
                              onTap: _onAddCard,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldTitle extends StatelessWidget {
  final String title;

  const _FieldTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 6.h, bottom: 6.h),
      child: AppText(
        text: title,
        textSize: 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
      ),
    );
  }
}

/// Groups digits like: 4242 4242 4242 4242
class _CardNumberGroupingFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\s+'), '');
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      buffer.write(digits[i]);
      final index = i + 1;
      if (index % 4 == 0 && index != digits.length) buffer.write(' ');
    }
    final text = buffer.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Formats MMYY => MM/YY
class _ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length <= 2) {
      return TextEditingValue(
        text: digits,
        selection: TextSelection.collapsed(offset: digits.length),
      );
    }

    final rest = digits.substring(2, digits.length.clamp(2, 4));
    final text = '${digits.substring(0, 2)}/${rest}';

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
