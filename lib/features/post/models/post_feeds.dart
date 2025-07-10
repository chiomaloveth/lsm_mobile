import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_feeds.g.dart';

@JsonSerializable()
class PostFeeds {
  final bool error;
  final String message;
  final List<Post> data;

  PostFeeds({required this.error, required this.message, required this.data});

  factory PostFeeds.fromJson(Map<String, dynamic> json) =>
      _$PostFeedsFromJson(json);

  Map<String, dynamic> toJson() => _$PostFeedsToJson(this);

  @override
  String toString() {
    return 'PostFeeds(error: $error, message: $message, data: $data)';
  }
}

@JsonSerializable()
class Post {
  @JsonKey(name: '_id')
  final String id;
  String? title;
  String? content;
  String? imageUrl;
  String? videoUrl;
  Category? category;
  String? slug;
  bool? isFeatured;
  bool? isAnonymous;
  bool? isReported;
  String? createdAt;
  String? updatedAt;
  Author? author;
  int? likesCount;
  int? savesCount;
  int? commentsCount;
  bool? isLiked;
  bool? isSaved;

  Post({
    required this.id,
    this.title,
    this.content,
    this.imageUrl,
    this.videoUrl,
    this.category,
    this.slug,
    this.isFeatured,
    this.isAnonymous,
    this.isReported,
    this.createdAt,
    this.updatedAt,
    this.author,
    this.likesCount,
    this.savesCount,
    this.commentsCount,
    this.isLiked,
    this.isSaved,
  });

  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);

  Map<String, dynamic> toJson() => _$PostToJson(this);

  @override
  String toString() {
    return 'Post(id: $id, title: $title, content: $content, imageUrl: $imageUrl, videoUrl: $videoUrl, category: $category, slug: $slug, isFeatured: $isFeatured, isAnonymous: $isAnonymous, isReported: $isReported, createdAt: $createdAt, updatedAt: $updatedAt, author: $author, likesCount: $likesCount, savesCount: $savesCount, commentsCount: $commentsCount, isLiked: $isLiked, isSaved: $isSaved)';
  }
}

@JsonSerializable()
class Category {
  @JsonKey(name: '_id')
  final String id;
  final String title;
  final String slug;

  Category({required this.id, required this.title, required this.slug});

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}

@JsonSerializable()
class Author {
  @JsonKey(name: '_id')
  final String id;
  final String firstName;
  final String lastName;
  final String? profilePicture;
  final String? username;

  Author({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.profilePicture,
    required this.username,
  });

  factory Author.fromJson(Map<String, dynamic> json) => _$AuthorFromJson(json);

  Map<String, dynamic> toJson() => _$AuthorToJson(this);

  @override
  String toString() {
    return 'Author(id: $id, firstName: $firstName, lastName: $lastName, profilePicture: $profilePicture)';
  }
}
