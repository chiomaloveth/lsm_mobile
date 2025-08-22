import 'package:json_annotation/json_annotation.dart';

part 'trending_categories.g.dart';

@JsonSerializable()
class TrendingCategoriesResponse {
  final bool error;
  final String message;
  final List<TrendingCategory> data;
  final Pagination pagination;

  TrendingCategoriesResponse({
    required this.error,
    required this.message,
    required this.data,
    required this.pagination,
  });

  factory TrendingCategoriesResponse.fromJson(Map<String, dynamic> json) =>
      _$TrendingCategoriesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TrendingCategoriesResponseToJson(this);
}

@JsonSerializable()
class TrendingCategory {
  @JsonKey(name: '_id')
  final String id;
  final String title;
  final String slug;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int postCount;

  TrendingCategory({
    required this.id,
    required this.title,
    required this.slug,
    required this.createdAt,
    required this.updatedAt,
    required this.postCount,
  });

  factory TrendingCategory.fromJson(Map<String, dynamic> json) =>
      _$TrendingCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$TrendingCategoryToJson(this);
}

@JsonSerializable()
class Pagination {
  @JsonKey(name: 'current_page')
  final int currentPage;
  @JsonKey(name: 'per_page')
  final int perPage;
  final int total;
  @JsonKey(name: 'total_pages')
  final int totalPages;
  @JsonKey(name: 'has_next_page')
  final bool hasNextPage;
  @JsonKey(name: 'has_prev_page')
  final bool hasPrevPage;

  Pagination({
    required this.currentPage,
    required this.perPage,
    required this.total,
    required this.totalPages,
    required this.hasNextPage,
    required this.hasPrevPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationToJson(this);
}
