// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follow_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FollowResponse _$FollowResponseFromJson(Map<String, dynamic> json) =>
    FollowResponse(
      error: json['error'] as bool,
      message: json['message'] as String,
      data:
          (json['data'] as List<dynamic>)
              .map((e) => FollowUser.fromJson(e as Map<String, dynamic>))
              .toList(),
      pagination: Pagination.fromJson(
        json['pagination'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$FollowResponseToJson(FollowResponse instance) =>
    <String, dynamic>{
      'error': instance.error,
      'message': instance.message,
      'data': instance.data,
      'pagination': instance.pagination,
    };

FollowUser _$FollowUserFromJson(Map<String, dynamic> json) => FollowUser(
  id: json['_id'] as String,
  followerId: json['followerId'] as String,
  followingId: FollowingUser.fromJson(
    json['followingId'] as Map<String, dynamic>,
  ),
  followedAt: json['followedAt'] as String,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  v: (json['__v'] as num).toInt(),
);

Map<String, dynamic> _$FollowUserToJson(FollowUser instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'followerId': instance.followerId,
      'followingId': instance.followingId,
      'followedAt': instance.followedAt,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.v,
    };

FollowingUser _$FollowingUserFromJson(Map<String, dynamic> json) =>
    FollowingUser(
      id: json['_id'] as String,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      profilePicture: json['profilePicture'] as String?,
      username: json['username'] as String,
    );

Map<String, dynamic> _$FollowingUserToJson(FollowingUser instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'profilePicture': instance.profilePicture,
      'username': instance.username,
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
