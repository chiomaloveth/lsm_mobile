import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lsm_app/features/post/models/post_feeds.dart';

part 'single_post_field.g.dart';

@JsonSerializable()
class SinglePostFeed {
  final bool error;
  final String message;
  final Post post;

  SinglePostFeed({
    required this.error,
    required this.message,
    required this.post,
  });

  factory SinglePostFeed.fromJson(Map<String, dynamic> json) =>
      _$SinglePostFeedFromJson(json);

  Map<String, dynamic> toJson() => _$SinglePostFeedToJson(this);
}
