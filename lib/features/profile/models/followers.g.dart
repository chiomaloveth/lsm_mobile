// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'followers.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FollowersResponse _$FollowersResponseFromJson(Map<String, dynamic> json) =>
    FollowersResponse(
      error: json['error'] as bool,
      message: json['message'] as String,
      data:
          (json['data'] as List<dynamic>)
              .map((e) => Followers.fromJson(e as Map<String, dynamic>))
              .toList(),
      pagination: Pagination.fromJson(
        json['pagination'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$FollowersResponseToJson(FollowersResponse instance) =>
    <String, dynamic>{
      'error': instance.error,
      'message': instance.message,
      'data': instance.data,
      'pagination': instance.pagination,
    };

Followers _$FollowersFromJson(Map<String, dynamic> json) => Followers(
  id: json['_id'] as String,
  followerId: FollowingUser.fromJson(
    json['followerId'] as Map<String, dynamic>,
  ),
  followingId: json['followingId'] as String,
  followedAt: json['followedAt'] as String,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  v: (json['__v'] as num).toInt(),
);

Map<String, dynamic> _$FollowersToJson(Followers instance) => <String, dynamic>{
  '_id': instance.id,
  'followingId': instance.followingId,
  'followerId': instance.followerId,
  'followedAt': instance.followedAt,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  '__v': instance.v,
};
