import 'package:dio/dio.dart';
import 'package:week6_api_app/core/constants/api_constants.dart';
import 'package:week6_api_app/core/network/api_error_handler.dart';
import 'package:week6_api_app/features/categories/data/models/category_model.dart';

abstract class CategoryRemoteDataSource {
  Future<List<CategoryModel>> getCategories();
  Future<void> createCategory(String name);
  Future<void> updateCategory({required int id, required String name});
  Future<void> deleteCategory(int id);
}

class CategoryRemoteDataSourceImpl implements CategoryRemoteDataSource {
  final Dio _dio;

  CategoryRemoteDataSourceImpl(this._dio);

  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dio.get(ApiConstants.categories);
      final data = response.data;

      List<dynamic> rawList = [];
      if (data is List) {
        rawList = data;
      } else if (data is Map<String, dynamic>) {
        if (data['data'] is List) {
          rawList = data['data'] as List;
        } else if (data['items'] is List) {
          rawList = data['items'] as List;
        }
      }

      return rawList
          .whereType<Map<String, dynamic>>()
          .map(CategoryModel.fromJson)
          .toList();
    } catch (e) {
      throw ApiErrorHandler.handle(e);
    }
  }

  @override
  Future<void> createCategory(String name) async {
    try {
      await _dio.post(
        ApiConstants.categories,
        data: {'name': name},
      );
    } catch (e) {
      throw ApiErrorHandler.handle(e);
    }
  }

  @override
  Future<void> updateCategory({
    required int id,
    required String name,
  }) async {
    try {
      await _dio.put(
        '${ApiConstants.categories}/$id',
        data: {
          'id': id,
          'name': name,
        },
      );
    } catch (e) {
      throw ApiErrorHandler.handle(e);
    }
  }

  @override
  Future<void> deleteCategory(int id) async {
    try {
      await _dio.delete('${ApiConstants.categories}/$id');
    } catch (e) {
      throw ApiErrorHandler.handle(e);
    }
  }
}