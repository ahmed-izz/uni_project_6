import 'package:get/get.dart';
import 'package:week6_api_app/core/network/dio_client.dart';
import 'package:week6_api_app/core/storage/token_storage_service.dart';
import 'package:week6_api_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:week6_api_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:week6_api_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:week6_api_app/features/auth/presentation/controllers/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(Get.find<DioClient>().dio),
      fenix: true,
    );
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: Get.find<AuthRemoteDataSource>(),
        tokenStorage: Get.find<TokenStorageService>(),
      ),
      fenix: true,
    );
    Get.lazyPut<AuthController>(
      () => AuthController(Get.find<AuthRepository>()),
      fenix: true,
    );
  }
}