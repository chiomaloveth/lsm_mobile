import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lsm_app/features/post/models/post_feeds.dart';

part 'comments.g.dart';

@JsonSerializable()
class Comments {
  final bool error;
  final String message;
  final List<Comment> data;

  Comments({required this.error, required this.message, required this.data});

  factory Comments.fromJson(Map<String, dynamic> json) =>
      _$CommentsFromJson(json);

  Map<String, dynamic> toJson() => _$CommentsToJson(this);
}

@JsonSerializable()
class Comment {
  @JsonKey(name: '_id')
  String id;
  String content;
  bool isAnonymous;
  bool isReported;
  String createdAt;
  int likesCount;
  int savesCount;
  bool isLiked;
  bool isSaved;
  Author author;

  Comment({
    required this.id,
    required this.content,
    required this.isAnonymous,
    required this.isReported,
    required this.createdAt,
    required this.likesCount,
    required this.savesCount,
    required this.isLiked,
    required this.isSaved,
    required this.author,
  });

  factory Comment.fromJson(Map<String, dynamic> json) =>
      _$CommentFromJson(json);

  Map<String, dynamic> toJson() => _$CommentToJson(this);
}
