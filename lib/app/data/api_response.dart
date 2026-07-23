import 'dart:async';
import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_connect/http/src/status/http_status.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'errors/api_error.dart';

// Update configs accordingly
abstract class ApiResponse {
  static T? getResponse<T>(Response<T> response) {
    final status = response.status;
    final bodyString = response.bodyString;

    // if (status.connectionError) {
    //   throw const ApiError(
    //     type: ErrorType.noConnection,
    //     error: AppStrings.noConnection,
    //   );
    // }

    if (bodyString == null || bodyString.trim().isEmpty) {
      throw const ApiError(error: AppStrings.somethingWentWrong);
    }

    try {
      final res = jsonDecode(bodyString);
      // ✅ Successful response
      if (response.isOk) {
        if (res is Map && res['errorcode'] != null) {
          if (res['errorcode'].toString() == 'invalidtoken') {
            throw const ApiError(
              type: ErrorType.response,
              error: AppStrings.unauthorize,
            );
          } else {
            throw ApiError(
              type: ErrorType.response,
              error:
                  res['msg']?.toString() ??
                  res['message']?.toString() ??
                  AppStrings.unknownError,
            );
          }
        }
        return response.body;
      }

      // ✅ Handle 400 specifically
      if (response.statusCode == 400 && res is Map) {
        final message =
            res['message']?.toString() ??
            "Please check your internet connection";
        throw ApiError(type: ErrorType.response, error: message);
      }

      // Other errors
      if (status.isServerError) {
        throw const ApiError();
      } else if (status.code == HttpStatus.requestTimeout) {
        throw const ApiError(
          type: ErrorType.connectTimeout,
          error: AppStrings.connectionTimeout,
        );
      } else if (response.unauthorized) {
        throw ApiError(
          type: ErrorType.unauthorize,
          error: _messageFrom(res) ?? AppStrings.unauthorize,
        );
      } else {
        throw ApiError(
          type: ErrorType.response,
          error: _messageFrom(res) ?? AppStrings.unknownError,
        );
      }
    } on FormatException {
      throw ApiError(
        type: response.isOk ? ErrorType.unknownError : ErrorType.response,
        error: response.isOk
            ? AppStrings.unknownError
            : _fallbackMessageForStatus(response.statusCode),
      );
    } on TimeoutException catch (e) {
      throw ApiError(
        type: ErrorType.connectTimeout,
        error: e.message?.toString() ?? AppStrings.connectionTimeout,
      );
    }
  }

  static String? _messageFrom(dynamic responseBody) {
    if (responseBody is! Map) return null;
    return responseBody['message']?.toString() ??
        responseBody['msg']?.toString() ??
        responseBody['error']?.toString();
  }

  static String _fallbackMessageForStatus(int? statusCode) {
    if (statusCode == HttpStatus.unauthorized) return AppStrings.unauthorize;
    if (statusCode != null && statusCode >= 500) {
      return 'Server error. Please try again after some time.';
    }
    return AppStrings.somethingWentWrong;
  }
}
