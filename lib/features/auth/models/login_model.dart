import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_model.freezed.dart';
part 'login_model.g.dart';

@freezed
class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    required bool error,
    required String message,
    required AuthData data,
  }) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}

@freezed
class AuthData with _$AuthData {
  const factory AuthData({required UserData data, required String token}) =
      _AuthData;

  factory AuthData.fromJson(Map<String, dynamic> json) =>
      _$AuthDataFromJson(json);
}

@freezed
class UserData with _$UserData {
  const factory UserData({
    @JsonKey(name: '_id') required String id,
    required String firstName,
    required String lastName,
    required String email,
    String? profilePicture,
    required bool isEmailVerified,
    required int tokenVersion,
    required bool signupCompleted,
    required String username,
    required String userType,
    bool? isAdminDefaultPassword,
    required bool isDeactivated,
    required String createdAt,
    required String updatedAt,
    @JsonKey(name: '__v') required int version,
    required String password,
  }) = _UserData;

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);
}

// {
//   "error": false,
//   "message": "User logged in successfully",
//   "data": {
//     "data": {
//       "_id": "6806c607bef9e6170f145964",
//       "firstName": "CLarke",
//       "lastName": "Developer",
//       "email": "johndownson@edny.net",
//       "profilePicture": null,
//       "isEmailVerified": true,
//       "tokenVersion": 0,
//       "signupCompleted": false,
//       "username": "johndownson",
//       "userType": "user",
//       "isAdminDefaultPassword": null,
//       "isDeactivated": false,
//       "createdAt": "2025-04-21T22:26:15.962Z",
//       "updatedAt": "2025-04-21T22:27:55.756Z",
//       "__v": 0,
//       "password": ""
//     },
//     "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbWFpbCI6ImpvaG5kb3duc29uQGVkbnkubmV0IiwidG9rZW5WZXJzaW9uIjowLCJ1c2VyVHlwZSI6InVzZXIiLCJ1c2VySWQiOiI2ODA2YzYwN2JlZjllNjE3MGYxNDU5NjQiLCJpYXQiOjE3NDgyNjA0NDcsImV4cCI6MTc0ODM0Njg0N30.XIG-xOCP7BMXbMy1DZjrTqjQx24CZOjpijRchqhI0KI"
//   }
// }
