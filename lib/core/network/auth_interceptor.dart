import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import 'package:week6_api_app/core/constants/api_constants.dart';
import 'package:week6_api_app/core/routes/app_routes.dart';
import 'package:week6_api_app/core/storage/token_storage_service.dart';

class AuthInterceptor extends QueuedInterceptor {
  final TokenStorageService _tokenStorage;
  final Dio _dio;

  AuthInterceptor({
    required TokenStorageService tokenStorage,
    required Dio dio,
  })  : _tokenStorage = tokenStorage,
        _dio = dio;

  bool _isAuthEndpoint(String path) {
    return path.endsWith(ApiConstants.login) ||
        path.endsWith(ApiConstants.register) ||
        path.endsWith(ApiConstants.refresh);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!_isAuthEndpoint(options.path)) {
      final token = _tokenStorage.accessToken;
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final requestOptions = err.requestOptions;
    final alreadyRetried = requestOptions.extra['retried'] == true;

    if (statusCode == 401 &&
        !_isAuthEndpoint(requestOptions.path) &&
        !alreadyRetried) {
      final refreshToken = _tokenStorage.refreshToken;
      if (refreshToken == null || refreshToken.isEmpty) {
        await _forceLogout();
        return handler.next(err);
      }

      try {
        // عميل Dio منفصل لتجديد التوكن دون الدخول في حلقة Interceptors
        final refreshDio = Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: ApiConstants.connectTimeout,
            receiveTimeout: ApiConstants.receiveTimeout,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        );

        final refreshResponse = await refreshDio.post(
          ApiConstants.refresh,
          data: {'refreshToken': refreshToken},
        );

        final data = refreshResponse.data;
        if (data is Map<String, dynamic> && data['accessToken'] != null) {
          final newAccessToken = data['accessToken'].toString();
          final newRefreshToken = data['refreshToken']?.toString();

          await _tokenStorage.saveAuthData(
            accessToken: newAccessToken,
            refreshToken: newRefreshToken,
          );

          requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';
          requestOptions.extra['retried'] = true;

          final retryResponse = await _dio.fetch(requestOptions);
          return handler.resolve(retryResponse);
        } else {
          await _forceLogout();
          return handler.next(err);
        }
      } catch (_) {
        await _forceLogout();
        return handler.next(err);
      }
    }

    handler.next(err);
  }

  Future<void> _forceLogout() async {
    await _tokenStorage.clearAll();
    if (Get.currentRoute != AppRoutes.login) {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}