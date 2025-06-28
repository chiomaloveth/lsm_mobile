// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_popular.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PopularUsers _$PopularUsersFromJson(Map<String, dynamic> json) => PopularUsers(
  error: json['error'] as bool,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>)
          .map((e) => UserData.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$PopularUsersToJson(PopularUsers instance) =>
    <String, dynamic>{
      'error': instance.error,
      'message': instance.message,
      'data': instance.data,
    };
