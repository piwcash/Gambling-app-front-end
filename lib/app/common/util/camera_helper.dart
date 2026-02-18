import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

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
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                color: AppColors.grey36454C,
                fontSize: 14,
              ),
            ),
            onPressed: (context) async {
              if (await isStorageEnabled()) {
                Get.back();
                getImageWithCropping(ImageSource.gallery, fileType);
              }
            },
          ),
          BottomSheetAction(
            title: Center(
              child: AppText(
                text: (fileType == "messages") ? "Upload PDF" : "Take Photo",
                textAlign: TextAlign.center,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                color: AppColors.grey36454C,
                fontSize: 14,
              ),
            ),
            onPressed: (context) async {
              // PDG
              if (fileType == "messages") {
                FilePickerResult? result = await FilePicker.platform.pickFiles(
                  type: FileType.custom,
                  allowedExtensions: ['pdf'],
                );
                if (result != null) {
                  PlatformFile file = result.files.first;
                  callback.onSuccessFile(file.path!, fileType ?? "", '');
                  Get.back();
                } else {
                  Get.snackbar("File", "No file selected");
                }
              } else {
                // IMAGES
                if (await isCameraEnabled()) {
                  Get.back();
                  getImageWithCropping(ImageSource.camera, fileType);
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
            fontFamily: AppStrings.fontFamilyRocGrotesk,
          ),
          onPressed: (BuildContext context) {
            Get.back();
          },
        ),
      );
    }
  }

  Future getImageWithCropping(ImageSource imageSource, String? fileType) async {
    XFile? imageFile = await picker.pickImage(source: imageSource);
    CroppedFile? croppedFile;
    if (imageFile != null) {
      croppedFile = await ImageCropper().cropImage(
        compressQuality: 40,
        sourcePath: imageFile.path,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Cropper',
            initAspectRatio: CropAspectRatioPreset.original,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
            lockAspectRatio: false,
          ),
          IOSUiSettings(
            title: 'Cropper',
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
          ),
        ],
      );
    }
    if (croppedFile != null) {
      callback.onSuccessFile(croppedFile.path, fileType ?? "", '');
    } else {
      debugPrint('No image selected.');
    }
  }

  Future<bool> isCameraEnabled() async {
    return true;
  }

  Future<bool> isStorageEnabled() async {
    return true;
  }
}
