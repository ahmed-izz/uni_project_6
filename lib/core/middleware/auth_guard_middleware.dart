import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:week6_api_app/core/routes/app_routes.dart';
import 'package:week6_api_app/core/storage/token_storage_service.dart';

class AuthGuardMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final tokenStorage = Get.find<TokenStorageService>();
    final hasToken = tokenStorage.hasToken;

    // حماية شاشة الأقسام: إعادة التوجيه لتسجيل الدخول إذا لم يوجد توكن
    if (route == AppRoutes.categories && !hasToken) {
      return const RouteSettings(name: AppRoutes.login);
    }

    // Auto-Login: إذا كان التوكن موجوداً وحاول المستخدم فتح login/register
    if ((route == AppRoutes.login || route == AppRoutes.register) &&
        hasToken) {
      return const RouteSettings(name: AppRoutes.categories);
    }

    return null;
  }
}