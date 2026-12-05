import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:week6_api_app/core/network/api_error_handler.dart';
import 'package:week6_api_app/core/routes/app_routes.dart';
import 'package:week6_api_app/features/auth/domain/repositories/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository;

  AuthController(this._authRepository);

  final isLoading = false.obs;
  final errorMessage = RxnString();

  Future<void> login({
    required String email,
    required String password,
  }) async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      await _authRepository.login(email: email.trim(), password: password);
      Get.offAllNamed(AppRoutes.categories);
    } on ApiException catch (e) {
      errorMessage.value = e.message;
      Get.snackbar(
        'خطأ في تسجيل الدخول',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade700,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      await _authRepository.register(email: email.trim(), password: password);
      Get.snackbar(
        'تم التسجيل بنجاح',
        'يمكنك الآن تسجيل الدخول بحسابك الجديد.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade700,
        colorText: Colors.white,
      );
      Get.offNamed(AppRoutes.login);
    } on ApiException catch (e) {
      errorMessage.value = e.message;
      Get.snackbar(
        'خطأ في إنشاء الحساب',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade700,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}