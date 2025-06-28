// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'single_post_field.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SinglePostFeed _$SinglePostFeedFromJson(Map<String, dynamic> json) =>
    SinglePostFeed(
      error: json['error'] as bool,
      message: json['message'] as String,
      post: Post.fromJson(json['post'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SinglePostFeedToJson(SinglePostFeed instance) =>
    <String, dynamic>{
      'error': instance.error,
      'message': instance.message,
      'post': instance.post,
    };
