import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:week6_api_app/core/constants/api_constants.dart';
import 'package:week6_api_app/core/network/auth_interceptor.dart';
import 'package:week6_api_app/core/storage/token_storage_service.dart';

class DioClient {
  late final Dio dio;

  DioClient(TokenStorageService tokenStorage) {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        sendTimeout: ApiConstants.sendTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      AuthInterceptor(
        tokenStorage: tokenStorage,
        dio: dio,
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
          error: true,
        ),
      );
    }
  }
}