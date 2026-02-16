import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AskCommunitySheet extends StatefulWidget {
  const AskCommunitySheet({super.key});

  @override
  State<AskCommunitySheet> createState() => _AskCommunitySheetState();
}

class _AskCommunitySheetState extends State<AskCommunitySheet> {
  final TextEditingController _questionController = TextEditingController();

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.45,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with title and close button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 20, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    text: 'Ask the Community',
                    textSize: 20.spMin,
                    fontFamily: AppStrings.fontFamilySFPro,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Icon(Icons.close, size: 24, color: AppColors.black),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Question label
                    AppText(
                      text: 'Question',
                      textSize: 16.spMin,
                      fontFamily: AppStrings.fontFamilySFPro,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
                    ),
                    yHeight(12.h),

                    // Question input field
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.greyE5E7EB,
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: _questionController,
                        maxLines: 8,
                        decoration: InputDecoration(
                          hintText: 'Enter Question',
                          hintStyle: TextStyle(
                            fontSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilySFPro,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey6A7282.withOpacity(0.5),
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(16),
                        ),
                        style: TextStyle(
                          fontSize: 16.spMin,
                          fontFamily: AppStrings.fontFamilySFPro,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    yHeight(24.h),
                  ],
                ),
              ),
            ),

            // Submit button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: GestureDetector(
                onTap: () {
                  // Handle submit action
                  if (_questionController.text.trim().isNotEmpty) {
                    // TODO: Submit question to backend
                    print('Question submitted: ${_questionController.text}');
                    Get.back();
                  } else {
                    // Show error - question is empty
                    Get.snackbar(
                      'Error',
                      'Please enter a question',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.yellowFDC700,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: AppText(
                    text: 'Submit',
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilySFPro,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
