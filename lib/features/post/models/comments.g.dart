// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comments.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Comments _$CommentsFromJson(Map<String, dynamic> json) => Comments(
  error: json['error'] as bool,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>)
          .map((e) => Comment.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$CommentsToJson(Comments instance) => <String, dynamic>{
  'error': instance.error,
  'message': instance.message,
  'data': instance.data,
};

Comment _$CommentFromJson(Map<String, dynamic> json) => Comment(
  id: json['_id'] as String,
  content: json['content'] as String,
  isAnonymous: json['isAnonymous'] as bool,
  isReported: json['isReported'] as bool,
  createdAt: json['createdAt'] as String,
  likesCount: (json['likesCount'] as num).toInt(),
  savesCount: (json['savesCount'] as num).toInt(),
  isLiked: json['isLiked'] as bool,
  isSaved: json['isSaved'] as bool,
  author: Author.fromJson(json['author'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CommentToJson(Comment instance) => <String, dynamic>{
  '_id': instance.id,
  'content': instance.content,
  'isAnonymous': instance.isAnonymous,
  'isReported': instance.isReported,
  'createdAt': instance.createdAt,
  'likesCount': instance.likesCount,
  'savesCount': instance.savesCount,
  'isLiked': instance.isLiked,
  'isSaved': instance.isSaved,
  'author': instance.author,
};
