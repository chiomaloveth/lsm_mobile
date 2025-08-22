import 'package:lsm_app/core/utils/enums.dart';
import 'package:lsm_app/features/post/models/comments.dart';
import 'package:lsm_app/features/post/models/current_user_posts.dart';
import 'package:lsm_app/features/post/models/list_popular.dart';
import 'package:lsm_app/features/post/models/post_categories_model.dart';
import 'package:lsm_app/features/post/models/post_feeds.dart';

class PostState {
  final PopularUsers? popularUsers;
  final String? errorMessage;
  final List<PostCategory>? categories;
  final List<Post> posts;
  final LoadingState state;
  PostCategory? category;
  CurrentUserPosts? currentUserPosts;
  CurrentUserPosts? otherUserPosts;
  Comments? comments;
  CurrentUserPosts? savedPosts;

  PostState({
    this.popularUsers,
    this.errorMessage,
    this.categories,
    this.state = LoadingState.initial,
    this.posts = const [],
    this.category,
    this.currentUserPosts,
    this.otherUserPosts,
    this.comments,
    this.savedPosts,
  });

  PostState copyWith({
    PopularUsers? popularUsers,
    String? errorMessage,
    List<PostCategory>? categories,
    LoadingState? state,
    List<Post>? posts,
    PostCategory? category,
    CurrentUserPosts? currentUserPosts,
    CurrentUserPosts? otherUserPosts,
    Comments? comments,
    CurrentUserPosts? savedPosts,
    bool clearOtherUserPosts = false,
  }) {
    return PostState(
      popularUsers: popularUsers ?? this.popularUsers,
      errorMessage: errorMessage ?? this.errorMessage,
      categories: categories ?? this.categories,
      state: state ?? this.state,
      posts: posts ?? this.posts,
      category: category ?? this.category,
      currentUserPosts: currentUserPosts ?? this.currentUserPosts,
      otherUserPosts:
          clearOtherUserPosts == true
              ? null
              : otherUserPosts ?? this.otherUserPosts,
      comments: comments ?? this.comments,
      savedPosts: savedPosts ?? this.savedPosts,
    );
  }
}

class CreatePostRequest {
  final String title;
  final String content;
  final String categoryId;
  final bool isAnonymous;
  final String? imageUrl;
  final String? videoUrl;

  CreatePostRequest({
    required this.title,
    required this.content,
    required this.categoryId,
    required this.isAnonymous,
    this.imageUrl,
    this.videoUrl,
  });
}
