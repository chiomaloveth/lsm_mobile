// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trending_categories.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrendingCategoriesResponse _$TrendingCategoriesResponseFromJson(
  Map<String, dynamic> json,
) => TrendingCategoriesResponse(
  error: json['error'] as bool,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>)
          .map((e) => TrendingCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
  pagination: Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TrendingCategoriesResponseToJson(
  TrendingCategoriesResponse instance,
) => <String, dynamic>{
  'error': instance.error,
  'message': instance.message,
  'data': instance.data,
  'pagination': instance.pagination,
};

TrendingCategory _$TrendingCategoryFromJson(Map<String, dynamic> json) =>
    TrendingCategory(
      id: json['_id'] as String,
      title: json['title'] as String,
      slug: json['slug'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      postCount: (json['postCount'] as num).toInt(),
    );

Map<String, dynamic> _$TrendingCategoryToJson(TrendingCategory instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'postCount': instance.postCount,
    };

Pagination _$PaginationFromJson(Map<String, dynamic> json) => Pagination(
  currentPage: (json['current_page'] as num).toInt(),
  perPage: (json['per_page'] as num).toInt(),
  total: (json['total'] as num).toInt(),
  totalPages: (json['total_pages'] as num).toInt(),
  hasNextPage: json['has_next_page'] as bool,
  hasPrevPage: json['has_prev_page'] as bool,
);

Map<String, dynamic> _$PaginationToJson(Pagination instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'per_page': instance.perPage,
      'total': instance.total,
      'total_pages': instance.totalPages,
      'has_next_page': instance.hasNextPage,
      'has_prev_page': instance.hasPrevPage,
    };
