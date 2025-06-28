import 'package:dartz/dartz.dart';
import 'package:lsm_app/core/error/failure.dart';
import 'package:lsm_app/features/post/models/comments.dart';
import 'package:lsm_app/features/post/models/current_user_posts.dart';
import 'package:lsm_app/features/post/models/list_popular.dart';
import 'package:lsm_app/features/post/models/post_categories_model.dart';
import 'package:lsm_app/features/post/models/post_feeds.dart';
import 'package:lsm_app/features/post/models/single_post_field.dart';
import 'package:lsm_app/features/post/provider/post_state.dart';

abstract class PostRepository {
  /// Fetches a list of popular users.
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  Future<Either<Failure, PopularUsers>> getPopularUsers();

  /// Follows/Unfollows a user.
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [followingId] is the id of the user to follow/unfollow.
  Future<Either<Failure, Unit>> followUser(String followingId);

  /// Fetches a list of post categories.
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  Future<Either<Failure, PostCategories>> getCategories();

  /// Creates a new post.
  ///
  /// Returns [Either] with success or failure.
  /// [request] is the request to create the post.
  Future<Either<Failure, Unit>> createPost(CreatePostRequest request);

  /// Get feeds
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [limit] is the limit of the posts
  /// [page] is the page number
  Future<Either<Failure, PostFeeds>> getFeeds(int limit, int page);

  /// Get single post
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [postId] is the id of the post
  Future<Either<Failure, SinglePostFeed>> getSinglePost(String postId);

  /// Create post comment
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [postId] is the id of the post
  /// [content] is the content of the comment
  Future<Either<Failure, Unit>> createPostComment({
    required String postId,
    required String content,
  });

  /// Get post comments
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [postId] is the id of the post
  Future<Either<Failure, Comments>> getPostComments(String postId);

  /// Like/Unlike post
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [postId] is the id of the post to like/unlike
  Future<Either<Failure, Unit>> likeUnlikePost(String postId);

  /// Save/Unsave post
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [postId] is the id of the post to save/unsave
  Future<Either<Failure, Unit>> saveUnsavePost(String postId);

  /// Report post
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [postId] is the id of the post to report
  Future<Either<Failure, Unit>> reportPost(String postId, String reason);

  /// Report comment
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [commentId] is the id of the comment to report
  Future<Either<Failure, Unit>> reportComment(String commentId, String reason);

  /// Delete post
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [postId] is the id of the post to delete
  Future<Either<Failure, Unit>> deletePost(String postId);

  /// Like/Unlike comment
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [commentId] is the id of the comment to like/unlike
  Future<Either<Failure, Unit>> likeUnlikeComment(String commentId);

  /// Save/Unsave comment
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [commentId] is the id of the comment to save/unsave
  Future<Either<Failure, Unit>> saveUnsaveComment(String commentId);

  /// Delete comment
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [commentId] is the id of the comment to delete
  Future<Either<Failure, Unit>> deleteComment(String commentId);

  /// Get current user posts
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [limit] is the limit of the posts
  /// [page] is the page number
  Future<Either<Failure, CurrentUserPosts>> getCurrentUserPosts(
    int limit,
    int page,
  );

  /// Get other user posts
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [limit] is the limit of the posts
  /// [page] is the page number
  Future<Either<Failure, CurrentUserPosts>> getOtherUserPosts(
    int limit,
    int page,
    String userId,
  );

  /// Get current user saved posts
  ///
  /// Returns [Either] with success or failure.
  /// [token] is the user's token.
  /// [limit] is the limit of the posts
  /// [page] is the page number
  Future<Either<Failure, CurrentUserPosts>> getCurrentUserSavedPosts(
    int limit,
    int page,
  );
}
