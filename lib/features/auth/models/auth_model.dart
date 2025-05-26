import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lsm_app/features/auth/models/login_model.dart';

part 'auth_model.freezed.dart';
part 'auth_model.g.dart';

@freezed
class AuthModel with _$AuthModel {
  const factory AuthModel({
    required bool error,
    required String message,
    required UserData data,
    required String token,
  }) = _AuthModel;

  factory AuthModel.fromJson(Map<String, dynamic> json) =>
      _$AuthModelFromJson(json);
}



// {
//     "error": false,
//     "message": "Otp verified successfully",
//     "data": {
//         "_id": "67fbdadc4df24049234d0144",
//         "firstName": null,
//         "lastName": null,
//         "email": "amaranthelfrieda@edny.net",
//         "isEmailVerified": true,
//         "tokenVersion": 0,
//         "signupCompleted": false,
//         "username": "amaranthelfrieda",
//         "userType": "user",
//         "createdAt": "2025-04-13T15:40:12.265Z",
//         "updatedAt": "2025-04-13T15:40:37.914Z",
//         "__v": 0,
//         "password": ""
//     },
//     "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbWFpbCI6ImFtYXJhbnRoZWxmcmllZGFAZWRueS5uZXQiLCJ0b2tlblZlcnNpb24iOjAsInVzZXJUeXBlIjoidXNlciIsInVzZXJJZCI6IjY3ZmJkYWRjNGRmMjQwNDkyMzRkMDE0NCIsImlhdCI6MTc0NDU1ODgzOCwiZXhwIjoxNzQ0NjQ1MjM4fQ.z5FJ37hschnfxOC2b3yLTPLdC1rteoxzbda2WPV519U"
// }