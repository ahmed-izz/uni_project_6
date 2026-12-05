import 'package:get/get.dart';
import 'package:week6_api_app/core/middleware/auth_guard_middleware.dart';
import 'package:week6_api_app/core/routes/app_routes.dart';
import 'package:week6_api_app/features/auth/presentation/bindings/auth_binding.dart';
import 'package:week6_api_app/features/auth/presentation/pages/login_page.dart';
import 'package:week6_api_app/features/auth/presentation/pages/register_page.dart';
import 'package:week6_api_app/features/categories/presentation/bindings/category_binding.dart';
import 'package:week6_api_app/features/categories/presentation/pages/categories_page.dart';

class AppPages {
  AppPages._();

  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: AuthBinding(),
      middlewares: [AuthGuardMiddleware()],
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
      binding: AuthBinding(),
      middlewares: [AuthGuardMiddleware()],
    ),
    GetPage(
      name: AppRoutes.categories,
      page: () => const CategoriesPage(),
      binding: CategoryBinding(),
      middlewares: [AuthGuardMiddleware()],
    ),
  ];
}