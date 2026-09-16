import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/jackpot_detail_model.dart';
import 'package:sportbetting/app/models/jackpot_list_model.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class JackpotListingController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  JackpotListModel? jackpotListModel;
  JackpotDetailModel? jackpotDetailModel;

  // Jackpot Listing Call
  Future<void> jackpotListCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.getApi(Constants.jackpotListUrl);
      ApiResponse.getResponse(response);
      jackpotListModel = JackpotListModel.fromJson(response.body);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.JACKPOT_LISTING);

      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Jackpot Details Call
  Future<void> jackpotDetailCall(int? id) async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.getApi(
        '${Constants.jackpotListDetailUrl}/$id',
      );
      ApiResponse.getResponse(response);
      jackpotDetailModel = JackpotDetailModel.fromJson(response.body);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.JACKPOT_DETAILS);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }
}
