import 'package:get/get.dart';
import 'package:week6_api_app/core/network/dio_client.dart';
import 'package:week6_api_app/core/storage/token_storage_service.dart';
import 'package:week6_api_app/features/categories/data/datasources/category_remote_datasource.dart';
import 'package:week6_api_app/features/categories/data/repositories/category_repository_impl.dart';
import 'package:week6_api_app/features/categories/domain/repositories/category_repository.dart';
import 'package:week6_api_app/features/categories/presentation/controllers/category_controller.dart';

class CategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CategoryRemoteDataSource>(
      () => CategoryRemoteDataSourceImpl(Get.find<DioClient>().dio),
      fenix: true,
    );
    Get.lazyPut<CategoryRepository>(
      () => CategoryRepositoryImpl(Get.find<CategoryRemoteDataSource>()),
      fenix: true,
    );
    Get.lazyPut<CategoryController>(
      () => CategoryController(
        repository: Get.find<CategoryRepository>(),
        tokenStorage: Get.find<TokenStorageService>(),
      ),
      fenix: true,
    );
  }
}