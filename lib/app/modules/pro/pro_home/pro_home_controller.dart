import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/pro_available_job_model.dart';
import 'package:get/get.dart';

class ProHomeController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  bool isLoadJob = false;
  AvailableJobModel? availableJobModel;

  @override
  void onInit() {
    super.onInit();
    getAvailableJobCall();
  }

  // Get available job call
  Future<void> getAvailableJobCall() async {
    try {
      isLoadJob = true;
      update();
      final response = await _apiHelper.postApi(Constants.availableJobUrl, {});
      ApiResponse.getResponse(response);
      availableJobModel = AvailableJobModel.fromJson(response.body);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadJob = false;
      update();
    }
  }
}
