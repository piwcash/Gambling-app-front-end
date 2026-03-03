import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';

import 'package:get/get.dart';

import '../../../../../models/active_job_model.dart';


class CustomerActiveJobController extends GetxController {

  /// ---------------- API HELPER ----------------
  final ApiHelper _apiHelper = ApiHelper.to;

  /// ---------------- STATE ----------------
  RxBool isLoading = false.obs;

  /// ---------------- MODEL ----------------
  ActiveJobModel? activeJobModel;

  /// ---------------- LIST ----------------
  RxList<Data> activeJobs = <Data>[].obs;

  /// ---------------- LIFECYCLE ----------------
  @override
  void onInit() {
    super.onInit();
    fetchActiveJobs();
  }

  /// ---------------- FETCH ACTIVE JOBS ----------------
  Future<void> fetchActiveJobs() async {
    try {
      isLoading.value = true;
      update();

      final response = await _apiHelper.getApi(Constants.getActiveJobsUrl);

      ApiResponse.getResponse(response);

      activeJobModel = ActiveJobModel.fromJson(response.body);

      activeJobs.value = activeJobModel?.data ?? [];

    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
      update();
    }
  }

  /// ---------------- PULL TO REFRESH ----------------
  Future<void> refreshActiveJobs() async {
    await fetchActiveJobs();
  }
}