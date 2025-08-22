import 'package:json_annotation/json_annotation.dart';

part 'explore_users.g.dart';

@JsonSerializable()
class ExploreUsersResponse {
  final bool error;
  final String message;
  final List<ExploreUser> data;
  final Pagination pagination;

  ExploreUsersResponse({
    required this.error,
    required this.message,
    required this.data,
    required this.pagination,
  });

  factory ExploreUsersResponse.fromJson(Map<String, dynamic> json) =>
      _$ExploreUsersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ExploreUsersResponseToJson(this);
}

@JsonSerializable()
class ExploreUser {
  @JsonKey(name: '_id')
  final String id;
  final String? firstName;
  final String? lastName;
  final String email;
  final String? profilePicture;
  final String username;
  final String userType;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isFollowing;

  ExploreUser({
    required this.id,
    this.firstName,
    this.lastName,
    required this.email,
    this.profilePicture,
    required this.username,
    required this.userType,
    required this.createdAt,
    required this.updatedAt,
    required this.isFollowing,
  });

  factory ExploreUser.fromJson(Map<String, dynamic> json) =>
      _$ExploreUserFromJson(json);

  Map<String, dynamic> toJson() => _$ExploreUserToJson(this);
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
