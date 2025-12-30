import 'package:get/get.dart';
export 'package:capturepro/app/common/util/extensions.dart';

abstract class ApiHelper {
  static ApiHelper get to => Get.find();

  Future<Response> getApi(String url);
  Future<Response> postApi(String url, body);
}
