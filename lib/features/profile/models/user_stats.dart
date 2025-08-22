import 'package:json_annotation/json_annotation.dart';

part 'user_stats.g.dart';

@JsonSerializable()
class UserStats {
  bool? error;
  String? message;
  UserStatsData? data;

  UserStats({required this.error, required this.message, required this.data});

  factory UserStats.fromJson(Map<String, dynamic> json) =>
      _$UserStatsFromJson(json);

  Map<String, dynamic> toJson() => _$UserStatsToJson(this);
  @override
  String toString() {
    return 'UserStats(error: $error, message: $message, data: $data)';
  }
}

@JsonSerializable()
class UserStatsData {
  @JsonKey(name: '_id')
  String? id;
  String? firstName;
  String? lastName;
  String? email;
  String? profilePicture;
  bool? isEmailVerified;
  String? username;
  String? userType;
  String? createdAt;
  String? updatedAt;
  int? followersCount;
  int? followingCount;
  bool? isFollowing;

  UserStatsData({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.profilePicture,
    this.isEmailVerified,
    this.username,
    this.userType,
    this.createdAt,
    this.updatedAt,
    this.followersCount,
    this.followingCount,
    this.isFollowing,
  });

  factory UserStatsData.fromJson(Map<String, dynamic> json) =>
      _$UserStatsDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserStatsDataToJson(this);

  @override
  String toString() {
    return 'UserStatsData(id: $id, firstName: $firstName, lastName: $lastName, email: $email, profilePicture: $profilePicture, isEmailVerified: $isEmailVerified, username: $username, userType: $userType, createdAt: $createdAt, updatedAt: $updatedAt, followersCount: $followersCount, followingCount: $followingCount, isFollowing: $isFollowing)';
  }
}
