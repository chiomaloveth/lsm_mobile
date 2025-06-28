import 'package:json_annotation/json_annotation.dart';
import 'package:lsm_app/features/auth/models/login_model.dart';

part 'list_popular.g.dart';

@JsonSerializable()
class PopularUsers {
  final bool error;
  final String message;
  final List<UserData> data;

  PopularUsers({
    required this.error,
    required this.message,
    required this.data,
  });

  factory PopularUsers.fromJson(Map<String, dynamic> json) =>
      _$PopularUsersFromJson(json);

  Map<String, dynamic> toJson() => _$PopularUsersToJson(this);
}




// {
//     "error": false,
//     "message": "Popular users fetched successfully",
//     "data": [
//         {
//             "_id": "67fbdadc4df24049234d0144",
//             "firstName": "Williams",
//             "lastName": "Andrew",
//             "email": "amaranthelfrieda@edny.net",
//             "isEmailVerified": true,
//             "tokenVersion": 0,
//             "signupCompleted": false,
//             "username": "pureHeartLogic",
//             "userType": "user",
//             "createdAt": "2025-04-13T15:40:12.265Z",
//             "updatedAt": "2025-04-13T15:55:19.352Z",
//             "__v": 0,
//             "isDeactivated": false,
//             "followerCount": 0
//         }
//     ]
// }