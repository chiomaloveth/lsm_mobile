import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'post_clients.g.dart';

@RestApi()
abstract class PostClients {
  factory PostClients(Dio dio, {String baseUrl}) = _PostClients;

  /// Get popular users
  ///
  /// [token] is the token of the user
  ///
  /// Returns a [HttpResponse] with a [PopularUsers] object
  @GET("/post/popular-users")
  Future<HttpResponse> getPopularUsers();

  /// Follow/Unfollow a user
  ///
  /// [token] is the token of the user
  /// [body] is the body of the request that contains the following id which is the user id of the user to follow
  ///
  /// Returns a [HttpResponse] with a [String] object
  @POST("/follows/follow")
  Future<HttpResponse> followUser(
    @Body() Map<String, dynamic> body, //following id
  );

  /// Get categories
  ///
  /// [token] is the token of the user
  ///
  /// Returns a [HttpResponse] with a [List<Category>] object
  @GET("/post/categories")
  Future<HttpResponse> getCategories();

  /// Create a post
  ///
  /// [token] is the token of the user
  /// [body] is the body of the request that contains the post data
  ///
  /// Returns a [HttpResponse] with a [String] object
  @POST("/post/")
  Future<HttpResponse> createPost(@Body() Map<String, dynamic> body);

  /// Get feeds
  ///
  /// [token] is the token of the user
  /// [limit] is the limit of the posts
  /// [page] is the page number
  ///
  /// Returns a [HttpResponse] with a [List<Post>] object
  @GET("/post/feeds")
  Future<HttpResponse> getFeeds(
    @Query("limit") int limit,
    @Query("page") int page,
    @Header("Authorization") String token,
  );

  /// Get a single post
  ///
  /// [token] is the token of the user
  /// [postId] is the id of the post
  ///
  /// Returns a [HttpResponse] with a [Post] object
  @GET("/post/{postId}")
  Future<HttpResponse> getSinglePost({@Path("postId") required String postId});

  /// Create a post comment
  ///
  /// [token] is the token of the user
  /// [body] is the body of the request that contains the comment data (comment, postId)
  ///
  /// Returns a [HttpResponse] with a [String] object
  @POST("/post/comment")
  Future<HttpResponse> createPostComment({
    @Body() required Map<String, dynamic> body, //comment, postId
  });

  /// Get post comments
  ///
  /// [token] is the token of the user
  /// [postId] is the id of the post
  ///
  /// Returns a [HttpResponse] with a [List<Comment>] object
  @GET("/post/comments/{postId}")
  Future<HttpResponse> getPostComments({
    @Path("postId") required String postId,
  });

  /// Like/Unlike a post
  ///
  /// [token] is the token of the user
  /// [postId] is the id of the post
  ///
  /// Returns a [HttpResponse] with a [String] object
  @POST("/post/{postId}/like")
  Future<HttpResponse> likeUnlikePost({@Path("postId") required String postId});

  /// Save/Unsave a post
  ///
  /// [token] is the token of the user
  /// [postId] is the id of the post
  ///
  /// Returns a [HttpResponse] with a [String] object
  @POST("/post/{postId}/save")
  Future<HttpResponse> saveUnsavePost({@Path("postId") required String postId});

  /// Report a post
  ///
  /// [token] is the token of the user
  /// [postId] is the id of the post
  /// [body] is the body of the request that contains the report reason
  ///
  /// Returns a [HttpResponse] with a [String] object
  @POST("/post/comment/{postId}/report")
  Future<HttpResponse> reportPost({
    @Path("postId") required String postId,
    @Body() required Map<String, dynamic> body, //reportReason
  });

  /// Delete a post
  ///
  /// [token] is the token of the user
  /// [postId] is the id of the post
  ///
  /// Returns a [HttpResponse] with a [String] object
  @DELETE("/post/{postId}/delete")
  Future<HttpResponse> deletePost({@Path("postId") required String postId});

  /// Like/Unlike a comment
  ///
  /// [token] is the token of the user
  /// [commentId] is the id of the comment
  ///
  /// Returns a [HttpResponse] with a [String] object
  @POST("/post/comment/{commentId}/like")
  Future<HttpResponse> likeUnlikeComment({
    @Path("commentId") required String commentId,
  });

  /// Save/Unsave a comment
  ///
  /// [token] is the token of the user
  /// [commentId] is the id of the comment
  ///
  /// Returns a [HttpResponse] with a [String] object
  @POST("/post/comment/{commentId}/save")
  Future<HttpResponse> saveUnsaveComment({
    @Path("commentId") required String commentId,
  });

  /// Report a comment
  ///
  /// [token] is the token of the user
  /// [commentId] is the id of the comment
  /// [body] is the body of the request that contains the report reason
  ///
  /// Returns a [HttpResponse] with a [String] object
  @POST("/post/comment/{commentId}/report")
  Future<HttpResponse> reportComment({
    @Path("commentId") required String commentId,
    @Body() required Map<String, dynamic> body, //reportReason
  });

  /// Delete a comment
  ///
  /// [token] is the token of the user
  /// [commentId] is the id of the comment
  ///
  /// Returns a [HttpResponse] with a [String] object
  @DELETE("/post/comment/{commentId}/delete")
  Future<HttpResponse> deleteComment({
    @Path("commentId") required String commentId,
  });

  /// Get current user posts
  ///
  /// [token] is the token of the user
  /// [limit] is the limit of the posts
  /// [page] is the page number
  ///
  /// Returns a [HttpResponse] with a [List<Post>] object
  @GET("/post/my-posts")
  Future<HttpResponse> getCurrentUserPosts({
    @Query("limit") required int limit,
    @Query("page") required int page,
  });

  /// Get other user posts
  ///
  /// [token] is the token of the user
  /// [limit] is the limit of the posts
  /// [page] is the page number
  /// [userId] is the id of the user
  ///
  /// Returns a [HttpResponse] with a [List<Post>] object
  @GET("/post/user-posts/{userId}")
  Future<HttpResponse> getOtherUserPosts({
    @Path("userId") required String userId,
    @Query("limit") required int limit,
    @Query("page") required int page,
  });

  /// Get saved posts
  ///
  /// [token] is the token of the user
  /// [limit] is the limit of the posts
  /// [page] is the page number
  ///
  /// Returns a [HttpResponse] with a [List<Post>] object
  @GET("/post/saved-posts")
  Future<HttpResponse> getSavedPosts({
    @Query("limit") required int limit,
    @Query("page") required int page,
  });
}
