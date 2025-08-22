import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/error/failure.dart';
import 'package:lsm_app/core/error/failure_handler.dart';
import 'package:lsm_app/core/local_repository/local_storage.dart';
import 'package:lsm_app/core/local_repository/storage_keys.dart';
import 'package:lsm_app/features/post/clients/post_clients.dart';
import 'package:lsm_app/features/post/models/comments.dart';
import 'package:lsm_app/features/post/models/current_user_posts.dart';
import 'package:lsm_app/features/post/models/list_popular.dart';
import 'package:lsm_app/features/post/models/post_categories_model.dart';
import 'package:lsm_app/features/post/models/post_feeds.dart';
import 'package:lsm_app/features/post/models/single_post_field.dart';
import 'package:lsm_app/features/post/provider/post_state.dart';
import 'package:lsm_app/features/post/repository/post_repository.dart';
import 'package:logger/logger.dart';

@LazySingleton(as: PostRepository)
class IPostRepository extends PostRepository {
  IPostRepository(this._localStorage, this.dio) {
    Logger().d(dio.options.headers['Authorization']);
    _client = PostClients(dio);
  }

  final LocalStorage _localStorage;
  late final PostClients _client;
  final Dio dio;

  @override
  Future<Either<Failure, PopularUsers>> getPopularUsers() async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);

      if (token == null) {
        return Left(FailureExtension.unknownError('Token is empty'));
      }
      final response = await _client.getPopularUsers();
      return Right(PopularUsers.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e('Error getting popular users, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> followUser(String followingId) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);

      if (token == null) {
        return Left(FailureExtension.unknownError('Token is empty'));
      }

      final response = await _client.followUser({"followingId": followingId});

      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }

      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error following user, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, PostCategories>> getCategories() async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);

      if (token == null) {
        return Left(FailureExtension.unknownError('Token is empty'));
      }

      final response = await _client.getCategories();
      log(response.data.toString());
      return Right(PostCategories.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e('Error getting categories, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> createPost(CreatePostRequest request) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);

      if (token == null) {
        return Left(FailureExtension.unknownError('Token is empty'));
      }

      final body1 = {
        "title": request.title,
        "content": request.content,
        "categoryId": request.categoryId,
        "isAnonymous": request.isAnonymous,
        "imageUrl": request.imageUrl,
        // "videoUrl": request.videoUrl,
      };

      final body2 = {
        "title": request.title,
        "content": request.content,
        "categoryId": request.categoryId,
        "isAnonymous": request.isAnonymous,
      };

      final response = await _client.createPost(
        (request.imageUrl?.isNotEmpty ?? false) || request.imageUrl != ""
            ? body1
            : body2,
      );

      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }

      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error creating post, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, PostFeeds>> getFeeds(int limit, int page) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      Logger().i('Fetchin feeds');
      if (token == null) {
        return Left(FailureExtension.unknownError('Token is empty'));
      }
      Logger().d("Dio headers:${dio.options.headers}");

      final response = await _client.getFeeds(limit, page, "Bearer $token");
      return Right(PostFeeds.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e('Error getting feeds, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> createPostComment({
    required String postId,
    required String content,
  }) async {
    try {
      final response = await _client.createPostComment(
        body: {
          "content": content, "postId": postId,
          //  "isAnonymous": false
        },
      );

      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }

      Logger().i(response.data.toString());

      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error creating post comment, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteComment(String commentId) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return Left(Failure.unknown(message: 'Token is empty'));
      }

      final response = await _client.deleteComment(commentId: commentId);

      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }

      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error deleting comment, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> deletePost(String postId) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return Left(Failure.unknown(message: 'Token is empty'));
      }
      final response = await _client.deletePost(postId: postId);

      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }

      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error deleting post, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Comments>> getPostComments(String postId) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return Left(Failure.unknown(message: 'Token is empty'));
      }

      final response = await _client.getPostComments(postId: postId);

      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }

      return Right(Comments.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e('Error getting post comments, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, SinglePostFeed>> getSinglePost(String postId) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return Left(Failure.unknown(message: 'Token is empty'));
      }

      final response = await _client.getSinglePost(postId: postId);

      return Right(SinglePostFeed.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e('Error getting single post, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> likeUnlikeComment(String commentId) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return Left(Failure.unknown(message: 'Token is empty'));
      }

      final response = await _client.likeUnlikeComment(commentId: commentId);

      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }

      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error liking/unliking comment, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> likeUnlikePost(String postId) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return Left(Failure.unknown(message: 'Token is empty'));
      }
      Logger().i('PostId: $postId');
      final response = await _client.likeUnlikePost(postId: postId);

      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }

      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error liking/unliking post, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> saveUnsaveComment(String commentId) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return Left(Failure.unknown(message: 'Token is empty'));
      }

      final response = await _client.saveUnsaveComment(commentId: commentId);

      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }

      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error saving/unsaving comment, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> saveUnsavePost(String postId) async {
    try {
      final token = await _localStorage.getString(
        key: "Bearer ${StorageKeys.authToken}",
      );
      if (token == null) {
        return Left(Failure.unknown(message: 'Token is empty'));
      }
      Logger().i('Token: $token');
      final response = await _client.saveUnsavePost(postId: postId);
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }
      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error saving/unsaving post, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, CurrentUserPosts>> getCurrentUserPosts(
    int limit,
    int page,
  ) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return Left(Failure.unknown(message: 'Token is empty'));
      }

      final response = await _client.getCurrentUserPosts(
        limit: limit,
        page: page,
      );

      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }
      log(response.data.toString(), name: 'response');
      return Right(CurrentUserPosts.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e(
        'Error getting current user posts, $e',
        stackTrace: stackTrace,
      );
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, CurrentUserPosts>> getOtherUserPosts(
    int limit,
    int page,
    String userId,
  ) async {
    try {
      Logger().i("userId: $userId");
      final response = await _client.getOtherUserPosts(
        limit: limit,
        page: page,
        userId: userId,
      );
      log(response.data.toString(), name: 'OTHER USER POSTS');
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }
      return Right(CurrentUserPosts.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e('Error getting other user posts, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, CurrentUserPosts>> getCurrentUserSavedPosts(
    int limit,
    int page,
  ) async {
    try {
      final response = await _client.getSavedPosts(limit: limit, page: page);
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }
      log(response.data.toString(), name: 'CURRENT USER SAVED POSTS');
      return Right(CurrentUserPosts.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e(
        'Error getting current user saved posts, $e',
        stackTrace: stackTrace,
      );
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> reportComment(
    String commentId,
    String reason,
  ) async {
    try {
      final response = await _client.reportComment(
        commentId: commentId,
        body: {"reportReason": reason},
      );
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }
      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error reporting comment, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> reportPost(String postId, String reason) async {
    try {
      final response = await _client.reportPost(
        postId: postId,
        body: {"reportReason": reason},
      );
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            message: response.data['message'],
            error: response.data['error'],
            type: response.data['status_code'],
          ),
        );
      }
      return const Right(unit);
    } catch (e, stackTrace) {
      Logger().e('Error reporting post, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }
}

// {
//     "title": "The Power of Testing",
//     "content": "Testing makes a difference",
//     "categoryId": "68067f36435f6712fe5133ea",
//     "isAnonymous": "true",
//     "imageUrl": "https://res.cloudinary.com/daks9uqy6/image/upload/v1745242554/posts-media/y1ibgjkmtdx0idvuqq6n.jpg" //optional,
//     // "videoUrl": ""  //optional
// }
