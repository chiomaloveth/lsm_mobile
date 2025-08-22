// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'explore_users.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExploreUsersResponse _$ExploreUsersResponseFromJson(
  Map<String, dynamic> json,
) => ExploreUsersResponse(
  error: json['error'] as bool,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>)
          .map((e) => ExploreUser.fromJson(e as Map<String, dynamic>))
          .toList(),
  pagination: Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ExploreUsersResponseToJson(
  ExploreUsersResponse instance,
) => <String, dynamic>{
  'error': instance.error,
  'message': instance.message,
  'data': instance.data,
  'pagination': instance.pagination,
};

ExploreUser _$ExploreUserFromJson(Map<String, dynamic> json) => ExploreUser(
  id: json['_id'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  email: json['email'] as String,
  profilePicture: json['profilePicture'] as String?,
  username: json['username'] as String,
  userType: json['userType'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isFollowing: json['isFollowing'] as bool,
);

Map<String, dynamic> _$ExploreUserToJson(ExploreUser instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'profilePicture': instance.profilePicture,
      'username': instance.username,
      'userType': instance.userType,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isFollowing': instance.isFollowing,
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
