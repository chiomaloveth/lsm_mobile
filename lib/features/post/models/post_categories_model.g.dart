// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_categories_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostCategories _$PostCategoriesFromJson(Map<String, dynamic> json) =>
    PostCategories(
      error: json['error'] as bool,
      message: json['message'] as String,
      data:
          (json['data'] as List<dynamic>)
              .map((e) => PostCategory.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$PostCategoriesToJson(PostCategories instance) =>
    <String, dynamic>{
      'error': instance.error,
      'message': instance.message,
      'data': instance.data,
    };

PostCategory _$PostCategoryFromJson(Map<String, dynamic> json) => PostCategory(
  id: json['_id'] as String,
  title: json['title'] as String,
  slug: json['slug'] as String,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  v: (json['__v'] as num).toInt(),
);

Map<String, dynamic> _$PostCategoryToJson(PostCategory instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.v,
    };
