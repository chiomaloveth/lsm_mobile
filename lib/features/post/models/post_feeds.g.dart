// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_feeds.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostFeeds _$PostFeedsFromJson(Map<String, dynamic> json) => PostFeeds(
  error: json['error'] as bool,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>)
          .map((e) => Post.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$PostFeedsToJson(PostFeeds instance) => <String, dynamic>{
  'error': instance.error,
  'message': instance.message,
  'data': instance.data,
};

Post _$PostFromJson(Map<String, dynamic> json) => Post(
  id: json['_id'] as String,
  title: json['title'] as String?,
  content: json['content'] as String?,
  imageUrl: json['imageUrl'] as String?,
  videoUrl: json['videoUrl'] as String?,
  category:
      json['category'] == null
          ? null
          : Category.fromJson(json['category'] as Map<String, dynamic>),
  slug: json['slug'] as String?,
  isFeatured: json['isFeatured'] as bool?,
  isAnonymous: json['isAnonymous'] as bool?,
  isReported: json['isReported'] as bool?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  author:
      json['author'] == null
          ? null
          : Author.fromJson(json['author'] as Map<String, dynamic>),
  likesCount: (json['likesCount'] as num?)?.toInt(),
  savesCount: (json['savesCount'] as num?)?.toInt(),
  commentsCount: (json['commentsCount'] as num?)?.toInt(),
  isLiked: json['isLiked'] as bool?,
  isSaved: json['isSaved'] as bool?,
);

Map<String, dynamic> _$PostToJson(Post instance) => <String, dynamic>{
  '_id': instance.id,
  'title': instance.title,
  'content': instance.content,
  'imageUrl': instance.imageUrl,
  'videoUrl': instance.videoUrl,
  'category': instance.category,
  'slug': instance.slug,
  'isFeatured': instance.isFeatured,
  'isAnonymous': instance.isAnonymous,
  'isReported': instance.isReported,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'author': instance.author,
  'likesCount': instance.likesCount,
  'savesCount': instance.savesCount,
  'commentsCount': instance.commentsCount,
  'isLiked': instance.isLiked,
  'isSaved': instance.isSaved,
};

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
  id: json['_id'] as String,
  title: json['title'] as String,
  slug: json['slug'] as String,
);

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
  '_id': instance.id,
  'title': instance.title,
  'slug': instance.slug,
};

Author _$AuthorFromJson(Map<String, dynamic> json) => Author(
  id: json['_id'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  profilePicture: json['profilePicture'] as String?,
  username: json['username'] as String?,
);

Map<String, dynamic> _$AuthorToJson(Author instance) => <String, dynamic>{
  '_id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'profilePicture': instance.profilePicture,
  'username': instance.username,
};
