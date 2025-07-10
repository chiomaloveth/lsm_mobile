import 'package:json_annotation/json_annotation.dart';
import 'package:lsm_app/features/profile/models/follow_user.dart';

part 'followers.g.dart';

@JsonSerializable()
class FollowersResponse {
  final bool error;
  final String message;
  final List<Followers> data;
  final Pagination pagination;

  FollowersResponse({
    required this.error,
    required this.message,
    required this.data,
    required this.pagination,
  });

  factory FollowersResponse.fromJson(Map<String, dynamic> json) =>
      _$FollowersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FollowersResponseToJson(this);
}

@JsonSerializable()
class Followers {
  @JsonKey(name: "_id")
  final String id;
  final String followingId;
  final FollowingUser followerId;
  final String followedAt;
  final String createdAt;
  final String updatedAt;
  @JsonKey(name: "__v")
  final int v;

  Followers({
    required this.id,
    required this.followerId,
    required this.followingId,
    required this.followedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Followers.fromJson(Map<String, dynamic> json) =>
      _$FollowersFromJson(json);

  Map<String, dynamic> toJson() => _$FollowersToJson(this);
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