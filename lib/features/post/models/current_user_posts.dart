import 'package:json_annotation/json_annotation.dart';
import 'package:lsm_app/features/post/models/post_feeds.dart';

part 'current_user_posts.g.dart';

@JsonSerializable()
class CurrentUserPosts {
  final bool error;
  final String message;
  final List<Post> data;
  final Pagination pagination;

  CurrentUserPosts({
    required this.error,
    required this.message,
    required this.data,
    required this.pagination,
  });

  factory CurrentUserPosts.fromJson(Map<String, dynamic> json) =>
      _$CurrentUserPostsFromJson(json);

  Map<String, dynamic> toJson() => _$CurrentUserPostsToJson(this);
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

  //  "current_page": 1,
  //       "per_page": 10,
  //       "total": 0,
  //       "total_pages": 0,
  //       "has_next_page": false,
  //       "has_prev_page": false
  //   }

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


// {
//   "error": false,
//   "message": "User posts fetched successfully",
//   "data": [],
//   "pagination": {
//     "current_page": 1,
//     "per_page": 10,
//     "total": 0,
//     "total_pages": 0,
//     "has_next_page": false,
//     "has_prev_page": false
//   }
// }