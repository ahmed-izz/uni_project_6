import 'package:dio/dio.dart';
import 'package:week6_api_app/core/constants/api_constants.dart';
import 'package:week6_api_app/core/network/api_error_handler.dart';
import 'package:week6_api_app/features/auth/data/models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<void> register({
    required String email,
    required String password,
  });

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<void> register({
    required String email,
    required String password,
  }) async {
    try {
      await _dio.post(
        ApiConstants.register,
        data: {
          'email': email,
          'password': password,
        },
      );
    } catch (e) {
      throw ApiErrorHandler.handle(e);
    }
  }

  @override
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      final data = response.data;
      if (data is Map<String, dynamic>) {
        final model = AuthResponseModel.fromJson(data, email: email);
        if (model.accessToken.isEmpty) {
          throw const ApiException('لم يتم استلام رمز الدخول من الخادم.');
        }
        return model;
      }

      throw const ApiException('صيغة استجابة تسجيل الدخول غير متوقعة.');
    } catch (e) {
      throw ApiErrorHandler.handle(e);
    }
  }
}