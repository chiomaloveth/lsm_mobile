// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    LoginResponse(
      error: json['error'] as bool,
      message: json['message'] as String,
      data: AuthData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseToJson(LoginResponse instance) =>
    <String, dynamic>{
      'error': instance.error,
      'message': instance.message,
      'data': instance.data,
    };

AuthData _$AuthDataFromJson(Map<String, dynamic> json) => AuthData(
  data: UserData.fromJson(json['data'] as Map<String, dynamic>),
  token: json['token'] as String,
);

Map<String, dynamic> _$AuthDataToJson(AuthData instance) => <String, dynamic>{
  'data': instance.data,
  'token': instance.token,
};

UserData _$UserDataFromJson(Map<String, dynamic> json) => UserData(
  id: json['_id'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  email: json['email'] as String?,
  profilePicture: json['profilePicture'] as String?,
  isEmailVerified: json['isEmailVerified'] as bool?,
  tokenVersion: (json['tokenVersion'] as num?)?.toInt(),
  signupCompleted: json['signupCompleted'] as bool?,
  username: json['username'] as String?,
  userType: json['userType'] as String?,
  isAdminDefaultPassword: json['isAdminDefaultPassword'] as bool?,
  isDeactivated: json['isDeactivated'] as bool?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  version: (json['__v'] as num?)?.toInt(),
  password: json['password'] as String?,
);

Map<String, dynamic> _$UserDataToJson(UserData instance) => <String, dynamic>{
  '_id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'email': instance.email,
  'profilePicture': instance.profilePicture,
  'isEmailVerified': instance.isEmailVerified,
  'tokenVersion': instance.tokenVersion,
  'signupCompleted': instance.signupCompleted,
  'username': instance.username,
  'userType': instance.userType,
  'isAdminDefaultPassword': instance.isAdminDefaultPassword,
  'isDeactivated': instance.isDeactivated,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  '__v': instance.version,
  'password': instance.password,
};
