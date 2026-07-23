import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';

abstract class CameraOnCompleteListener {
  void onSuccessFile(String file, String fileType, String thumbnail);
}

class CameraHelper {
  final picker = ImagePicker();
  BuildContext? context = Get.context;

  late CameraOnCompleteListener callback;

  CameraHelper(this.callback);

  void openImagePicker({String? fileType}) {
    if (context != null && (context?.mounted ?? false)) {
      showAdaptiveActionSheet(
        context: context!,
        isDismissible: true,
        bottomSheetColor: AppColors.black364153,
        actions: [
          BottomSheetAction(
            title: Center(
              child: AppText(
                text: "Choose From Library",
                textAlign: TextAlign.center,
                fontFamily: AppStrings.fontFamilyManrope,
                color: AppColors.grey36454C,
                fontSize: 14,
              ),
            ),
            onPressed: (ctx) async {
              if (await isStorageEnabled()) {
                if (!ctx.mounted) return;
                Navigator.of(ctx).pop();
                await Future.delayed(const Duration(milliseconds: 300));
                getImage(ImageSource.gallery, fileType);
              }
            },
          ),

          /// 📷 Camera OR 📄 PDF
          BottomSheetAction(
            title: Center(
              child: AppText(
                text: (fileType == "messages") ? "Upload PDF" : "Take Photo",
                textAlign: TextAlign.center,
                fontFamily: AppStrings.fontFamilyManrope,
                color: AppColors.grey36454C,
                fontSize: 14,
              ),
            ),
            onPressed: (ctx) async {
              if (fileType == "messages") {
                Navigator.of(ctx).pop(); // Close sheet first

                await Future.delayed(const Duration(milliseconds: 300));

                FilePickerResult? result = await FilePicker.pickFiles(
                  type: FileType.custom,
                  allowedExtensions: ['pdf'],
                );

                if (result != null) {
                  PlatformFile file = result.files.first;
                  final path = file.path;
                  if (path == null || path.isEmpty) {
                    Get.snackbar("File", "Unable to read selected file");
                    return;
                  }
                  callback.onSuccessFile(path, fileType ?? "", '');
                } else {
                  Get.snackbar("File", "No file selected");
                }
              } else {
                if (await isCameraEnabled()) {
                  if (!ctx.mounted) return;
                  Navigator.of(ctx).pop(); // Close sheet
                  await Future.delayed(const Duration(milliseconds: 300));
                  getImage(ImageSource.camera, fileType);
                }
              }
            },
          ),
        ],
        cancelAction: CancelAction(
          title: AppText(
            text: "Cancel",
            textAlign: TextAlign.center,
            color: AppColors.amaranth,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
          onPressed: (BuildContext ctx) {
            Navigator.of(ctx).pop();
          },
        ),
      );
    }
  }

  Future<void> getImage(ImageSource imageSource, String? fileType) async {
    XFile? imageFile = await picker.pickImage(source: imageSource);

    if (imageFile == null) {
      debugPrint('No image selected.');
      return;
    }

    callback.onSuccessFile(imageFile.path, fileType ?? "", '');
  }

  Future<bool> isCameraEnabled() async {
    return true;
  }

  Future<bool> isStorageEnabled() async {
    return true;
  }
}
