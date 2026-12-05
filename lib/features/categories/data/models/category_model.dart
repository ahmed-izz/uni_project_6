import 'package:week6_api_app/features/categories/domain/entities/category.dart';

class CategoryModel extends Category {
  const CategoryModel({
    required super.id,
    required super.name,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'] ?? json['categoryId'] ?? 0;
    final parsedId = rawId is int ? rawId : int.tryParse(rawId.toString()) ?? 0;
    final parsedName =
        (json['name'] ?? json['categoryName'] ?? '').toString();

    return CategoryModel(
      id: parsedId,
      name: parsedName,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}