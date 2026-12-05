import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:week6_api_app/core/network/dio_client.dart';
import 'package:week6_api_app/core/routes/app_pages.dart';
import 'package:week6_api_app/core/routes/app_routes.dart';
import 'package:week6_api_app/core/storage/token_storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة GetStorage
  await GetStorage.init();

  // تسجيل الخدمات الأساسية بشكل دائم
  final tokenStorage = Get.put(TokenStorageService(), permanent: true);
  Get.put(DioClient(tokenStorage), permanent: true);

  runApp(const Week6ApiApp());
}

class Week6ApiApp extends StatelessWidget {
  const Week6ApiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Week 6 API App',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      // AuthGuardMiddleware سيتحقق تلقائياً من التوكن:
      // - إذا وُجد التوكن: يدخل مباشرة إلى شاشة الأقسام (Auto-Login)
      // - إذا لم يوجد: يوجّه تلقائياً إلى /login
      initialRoute: AppRoutes.categories,
      getPages: AppPages.pages,
    );
  }
}