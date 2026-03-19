import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/get_storage.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/notification_list_model.dart';
import 'package:get/get.dart';

class ProNotificationController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  bool isLoadNotification = false;
  NotificationListModel? notificationListModel;

  // Get notification listing call
  Future<void> getNotificationList() async {
    isLoadNotification = true;
    update();
    try {
      final response = await _apiHelper.getApi(Constants.notificationListUrl);
      ApiResponse.getResponse(response);
      notificationListModel = NotificationListModel.fromJson(response.body);
      isLoadNotification = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadNotification = false;
      update();
    }
  }

  // Read count notification call
  Future<void> readNotification() async {
    update();
    try {
      final response = await _apiHelper.postApi(Constants.readNotification, {
        "id": UserStorage.getUser()?.data?.id,
      });
      ApiResponse.getResponse(response);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      update();
    }
  }
}
