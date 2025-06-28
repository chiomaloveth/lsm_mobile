// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserStats _$UserStatsFromJson(Map<String, dynamic> json) => UserStats(
  error: json['error'] as bool?,
  message: json['message'] as String?,
  data:
      json['data'] == null
          ? null
          : UserStatsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UserStatsToJson(UserStats instance) => <String, dynamic>{
  'error': instance.error,
  'message': instance.message,
  'data': instance.data,
};

UserStatsData _$UserStatsDataFromJson(Map<String, dynamic> json) =>
    UserStatsData(
      id: json['_id'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
      profilePicture: json['profilePicture'] as String?,
      isEmailVerified: json['isEmailVerified'] as bool?,
      username: json['username'] as String?,
      userType: json['userType'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      followersCount: (json['followersCount'] as num?)?.toInt(),
      followingCount: (json['followingCount'] as num?)?.toInt(),
      isFollowing: json['isFollowing'] as bool?,
    );

Map<String, dynamic> _$UserStatsDataToJson(UserStatsData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'profilePicture': instance.profilePicture,
      'isEmailVerified': instance.isEmailVerified,
      'username': instance.username,
      'userType': instance.userType,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'followersCount': instance.followersCount,
      'followingCount': instance.followingCount,
      'isFollowing': instance.isFollowing,
    };
