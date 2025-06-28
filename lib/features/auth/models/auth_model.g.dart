// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthModel _$AuthModelFromJson(Map<String, dynamic> json) => AuthModel(
  error: json['error'] as bool,
  message: json['message'] as String?,
  data:
      json['data'] == null
          ? null
          : UserData.fromJson(json['data'] as Map<String, dynamic>),
  token: json['token'] as String?,
);

Map<String, dynamic> _$AuthModelToJson(AuthModel instance) => <String, dynamic>{
  'error': instance.error,
  'message': instance.message,
  'data': instance.data,
  'token': instance.token,
};
