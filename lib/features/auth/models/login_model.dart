import 'package:json_annotation/json_annotation.dart';

part 'login_model.g.dart';

@JsonSerializable()
class LoginResponse {
  final bool error;
  final String message;
  final AuthData data;

  const LoginResponse({
    required this.error,
    required this.message,
    required this.data,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}

@JsonSerializable()
class AuthData {
  final UserData data;
  final String token;

  const AuthData({required this.data, required this.token});

  factory AuthData.fromJson(Map<String, dynamic> json) =>
      _$AuthDataFromJson(json);

  Map<String, dynamic> toJson() => _$AuthDataToJson(this);
}

@JsonSerializable()
class UserData {
  @JsonKey(name: '_id')
  final String id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? profilePicture;
  final bool? isEmailVerified;
  final int? tokenVersion;
  final bool? signupCompleted;
  final String? username;
  final String? userType;
  final bool? isAdminDefaultPassword;
  final bool? isDeactivated;
  final String? createdAt;
  final String? updatedAt;
  @JsonKey(name: '__v')
  final int? version;
  final String? password;

  const UserData({
    required this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.profilePicture,
    this.isEmailVerified,
    this.tokenVersion,
    this.signupCompleted,
    this.username,
    this.userType,
    this.isAdminDefaultPassword,
    this.isDeactivated,
    this.createdAt,
    this.updatedAt,
    this.version,
    this.password,
  });

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataToJson(this);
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
