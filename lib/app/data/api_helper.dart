import 'package:get/get.dart';

abstract class ApiHelper {
  static ApiHelper get to => Get.find();
  Future<Response> getApi(String url);
  Future<Response> postApi(String url, body);
  Future<Response> deleteApi(String url);
}
