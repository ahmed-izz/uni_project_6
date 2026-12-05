import 'package:week6_api_app/features/categories/domain/entities/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> getCategories();
  Future<void> createCategory(String name);
  Future<void> updateCategory({required int id, required String name});
  Future<void> deleteCategory(int id);
}