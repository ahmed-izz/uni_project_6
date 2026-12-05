import 'package:week6_api_app/features/categories/data/datasources/category_remote_datasource.dart';
import 'package:week6_api_app/features/categories/domain/entities/category.dart';
import 'package:week6_api_app/features/categories/domain/repositories/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource _remoteDataSource;

  CategoryRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<Category>> getCategories() => _remoteDataSource.getCategories();

  @override
  Future<void> createCategory(String name) =>
      _remoteDataSource.createCategory(name);

  @override
  Future<void> updateCategory({required int id, required String name}) =>
      _remoteDataSource.updateCategory(id: id, name: name);

  @override
  Future<void> deleteCategory(int id) => _remoteDataSource.deleteCategory(id);
}