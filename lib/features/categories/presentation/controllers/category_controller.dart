import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:week6_api_app/core/network/api_error_handler.dart';
import 'package:week6_api_app/core/routes/app_routes.dart';
import 'package:week6_api_app/core/storage/token_storage_service.dart';
import 'package:week6_api_app/features/categories/domain/entities/category.dart';
import 'package:week6_api_app/features/categories/domain/repositories/category_repository.dart';

class CategoryController extends GetxController {
  final CategoryRepository _repository;
  final TokenStorageService _tokenStorage;

  CategoryController({
    required CategoryRepository repository,
    required TokenStorageService tokenStorage,
  })  : _repository = repository,
        _tokenStorage = tokenStorage;

  final categories = <Category>[].obs;
  final isLoading = false.obs;
  final isSubmitting = false.obs;
  final errorMessage = RxnString();

  String get userEmail => _tokenStorage.userEmail ?? 'مستخدم';

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      final result = await _repository.getCategories();
      categories.assignAll(result);
    } on ApiException catch (e) {
      errorMessage.value = e.message;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> addCategory(String name) async {
    isSubmitting.value = true;
    try {
      await _repository.createCategory(name.trim());
      await fetchCategories();
      Get.snackbar(
        'تمت الإضافة',
        'تمت إضافة القسم "$name" بنجاح.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade700,
        colorText: Colors.white,
      );
      return true;
    } on ApiException catch (e) {
      Get.snackbar(
        'فشلت الإضافة',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade700,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<bool> editCategory({required int id, required String name}) async {
    isSubmitting.value = true;
    try {
      await _repository.updateCategory(id: id, name: name.trim());
      await fetchCategories();
      Get.snackbar(
        'تم التعديل',
        'تم تحديث اسم القسم بنجاح.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade700,
        colorText: Colors.white,
      );
      return true;
    } on ApiException catch (e) {
      Get.snackbar(
        'فشل التعديل',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade700,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> removeCategory(Category category) async {
    isSubmitting.value = true;
    try {
      await _repository.deleteCategory(category.id);
      categories.removeWhere((c) => c.id == category.id);
      Get.snackbar(
        'تم الحذف',
        'تم حذف القسم "${category.name}".',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade800,
        colorText: Colors.white,
      );
    } on ApiException catch (e) {
      Get.snackbar(
        'فشل الحذف',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade700,
        colorText: Colors.white,
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> logout() async {
    await _tokenStorage.clearAll();
    Get.offAllNamed(AppRoutes.login);
  }
}