import 'package:capturepro/socket/socket_helper.dart';
import 'package:get/get.dart' hide FormData;
import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/get_profile_model.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';

class CustomerMoreController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  bool isLoadProfile = false;
  GetProfileModel? profileModel;

  @override
  void onInit() {
    super.onInit();
    getProfileApi();
  }

  // Logout Api
  Future<void> logOutApi() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.logoutUrl, {});
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      await Storage.clearStorage();
      SocketHelper().disconnectSocket();
      Get.offAllNamed(Routes.LOGIN);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Fetch Get Profile Api
  Future<void> getProfileApi() async {
    try {
      isLoadProfile = true;
      update();
      final response = await _apiHelper.getApi(Constants.getProfileUrl);
      ApiResponse.getResponse(response);
      profileModel = GetProfileModel.fromJson(response.body);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadProfile = false;
      update();
    }
  }
}
