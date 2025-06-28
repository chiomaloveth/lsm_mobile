import 'package:json_annotation/json_annotation.dart';

part 'follow_user.g.dart';

@JsonSerializable()
class FollowResponse {
  final bool error;
  final String message;
  final List<FollowUser> data;
  final Pagination pagination;

  FollowResponse({
    required this.error,
    required this.message,
    required this.data,
    required this.pagination,
  });

  factory FollowResponse.fromJson(Map<String, dynamic> json) =>
      _$FollowResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FollowResponseToJson(this);
}

@JsonSerializable()
class FollowUser {
  @JsonKey(name: "_id")
  final String id;
  final String followerId;
  final FollowingUser followingId;
  final String followedAt;
  final String createdAt;
  final String updatedAt;
  @JsonKey(name: "__v")
  final int v;

  FollowUser({
    required this.id,
    required this.followerId,
    required this.followingId,
    required this.followedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory FollowUser.fromJson(Map<String, dynamic> json) =>
      _$FollowUserFromJson(json);

  Map<String, dynamic> toJson() => _$FollowUserToJson(this);
}

@JsonSerializable()
class FollowingUser {
  @JsonKey(name: "_id")
  final String id;
  final String? firstName;
  final String? lastName;
  final String? profilePicture;
  final String username;

  FollowingUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.profilePicture,
    required this.username,
  });

  factory FollowingUser.fromJson(Map<String, dynamic> json) =>
      _$FollowingUserFromJson(json);

  Map<String, dynamic> toJson() => _$FollowingUserToJson(this);
}

@JsonSerializable()
class Pagination {
  @JsonKey(name: "current_page")
  final int currentPage;
  @JsonKey(name: "per_page")
  final int perPage;
  final int total;
  @JsonKey(name: "total_pages")
  final int totalPages;
  @JsonKey(name: "has_next_page")
  final bool hasNextPage;
  @JsonKey(name: "has_prev_page")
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





// {
//     "error": false,
//     "message": "Following fetched successfully",
//     "data": [
//         {
//             "_id": "6845a66bd7d7c39bb429e77e",
//             "followerId": "6845a3b6d7d7c39bb429e759",
//             "followingId": {
//                 "_id": "6844a6cfb85055dd4c6c4345",
//                 "firstName": "Blue",
//                 "lastName": "Teckh",
//                 "profilePicture": null,
//                 "username": "@blueteckh"
//             },
//             "followedAt": "2025-06-08T15:04:11.385Z",
//             "createdAt": "2025-06-08T15:04:11.386Z",
//             "updatedAt": "2025-06-08T15:04:11.386Z",
//             "__v": 0
//         },
//         {
//             "_id": "6845a65fd7d7c39bb429e779",
//             "followerId": "6845a3b6d7d7c39bb429e759",
//             "followingId": {
//                 "_id": "683c855b94565b0d9d10712b",
//                 "firstName": "Johnson",
//                 "lastName": "Developer",
//                 "profilePicture": null,
//                 "username": "pureHeartDev123"
//             },
//             "followedAt": "2025-06-08T15:03:59.028Z",
//             "createdAt": "2025-06-08T15:03:59.029Z",
//             "updatedAt": "2025-06-08T15:03:59.029Z",
//             "__v": 0
//         }
//     ],
//     "pagination": {
//         "current_page": 1,
//         "per_page": 10,
//         "total": 2,
//         "total_pages": 1,
//         "has_next_page": false,
//         "has_prev_page": false
//     }
// }