// ignore_for_file: prefer_interpolation_to_compose_strings
import 'dart:async';

import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'api_helper.dart';

class ApiHelperImpl extends GetConnect implements ApiHelper {
  @override
  void onInit() {
    httpClient.baseUrl = Constants.baseUrl;
    httpClient.timeout = Constants.timeout;
    addRequestModifier();
    httpClient.addResponseModifier((request, response) {
      printInfo(
        info:
            'Status Code: ${response.statusCode}\n'
            'Data: ${response.bodyString?.toString() ?? ''}',
      );
      return response;
    });
  }
  //

  // Future<bool> _validateNetwork() async {
  //   final connected = await NetworkHelper.isConnected();
  //   if (!connected) {
  //     throw Exception("No internet connection. Please check your network.");
  //   }

  //   return true;
  // }

  void addRequestModifier() {
    httpClient.addRequestModifier<dynamic>((request) {
      request.headers['Accept'] = 'application/json';
      if (Storage.hasData(Constants.token)) {
        request.headers['Authorization'] =
            "Bearer " + Storage.getValue(Constants.token);
      }
      printInfo(
        info:
            'REQUEST ║ ${request.method.toUpperCase()}\n'
            'url: ${request.url}\n'
            'Headers: ${request.headers}\n'
            'Body: ${request.files?.toString() ?? ''}\n'
            'token: ${request.headers['Authorization']}\n',
      );

      return request;
    });
  }

  @override
  Future<Response<dynamic>> getApi(url) async {
    return await get(url);
  }

  @override
  Future<Response<dynamic>> postApi(url, body) async {
    printInfo(info: "url us :-> $url");
    return await post(url, body);
  }

  @override
  Future<Response<dynamic>> deleteApi(url) async {
    printInfo(info: "url us :-> $url");
    return await delete(url);
  }
}
