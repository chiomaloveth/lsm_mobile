// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/injection/injection.dart';
import 'package:lsm_app/core/service/provider/upload_provider.dart';
import 'package:lsm_app/core/utils/custom_snack_bar.dart';
import 'package:lsm_app/core/utils/enums.dart';
import 'package:lsm_app/features/post/provider/post_state.dart';
import 'package:lsm_app/features/post/repository/post_repository.dart';

final postProvider = StateNotifierProvider<PostProvider, PostState>(
  (ref) => sl<PostProvider>(),
);

@injectable
class PostProvider extends StateNotifier<PostState> {
  PostProvider(this._postRepository) : super(PostState());

  final PostRepository _postRepository;

  Future<void> getPopularUsers(BuildContext context) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _postRepository.getPopularUsers();
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        state = state.copyWith(popularUsers: success);
      },
    );
  }

  Future<bool> followUser(
    BuildContext context,
    String userId,
    bool isFollowing,
  ) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _postRepository.followUser(userId);
    EasyLoading.dismiss();

    return result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
        return false;
      },

      (success) {
        if (isFollowing) {
          showCustomSnackBar(
            context,
            message: 'Unfollowed successfully',
            type: SnackBarType.success,
            duration: Duration(seconds: 2),
          );
        } else {
          showCustomSnackBar(
            context,
            message: 'Followed successfully',
            type: SnackBarType.success,
            duration: Duration(seconds: 2),
          );
        }
        return true;
      },
    );
  }

  Future<void> getCategories(BuildContext context) async {
    // try {
    // EasyLoading.show(status: 'Loading...');
    state = state.copyWith(state: LoadingState.loading);
    final result = await _postRepository.getCategories();
    state = state.copyWith(state: LoadingState.loaded);
    // EasyLoading.dismiss();
    // } on Exception catch (e, stackTrace) {
    //   log(e.toString(), stackTrace: stackTrace);
    // }

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        state = state.copyWith(categories: success.data);
      },
    );
  }

  Future<void> createPost(
    BuildContext context, {
    required CreatePostRequest request,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _postRepository.createPost(request);
    EasyLoading.dismiss();
    result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
      },
      (success) async {
        sl<UploadProvider>().clear();
        showCustomSnackBar(
          context,
          message: 'Post created successfully',
          duration: Duration(seconds: 1),
          type: SnackBarType.success,
        );

        await Future.delayed(const Duration(seconds: 2));
        if (context.mounted) {
          context.pop();
        }
      },
    );
  }

  Future<void> getFeeds(BuildContext context) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _postRepository.getFeeds(10, 1);
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        log(success.data.toString());
        state = state.copyWith(posts: success.data);
      },
    );
  }

  Future<void> getSinglePost(BuildContext context, String postId) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _postRepository.getSinglePost(postId);
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        // showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        final postData = state.posts.where((element) {
          if (element.id == postId) {
            element.commentsCount = success.post.commentsCount;
            element.likesCount = success.post.likesCount;
            element.savesCount = success.post.savesCount;
            element.isLiked = success.post.isLiked;
            element.isSaved = success.post.isSaved;
          }
          return false;
        });
        if (postData.isNotEmpty) {
          state = state.copyWith(posts: postData.toList());
        }
      },
    );
  }

  Future<void> getCurrentUserPosts(
    BuildContext context, {
    required int limit,
    required int page,
  }) async {
    EasyLoading.show(status: 'Loading...');
    if (state.currentUserPosts?.data.isEmpty ?? true) {
      EasyLoading.dismiss();
    }
    final result = await _postRepository.getCurrentUserPosts(limit, page);
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        state = state.copyWith(currentUserPosts: success);
      },
    );
  }

  Future<bool> likeUnlikePost(BuildContext context, String postId) async {
    // EasyLoading.show(status: 'Loading...');
    final result = await _postRepository.likeUnlikePost(postId);
    // EasyLoading.dismiss();

    return result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
        return false;
      },
      (success) {
        // showCustomSnackBar(context, message: 'Post liked successfully');
        return true;
      },
    );
  }

  Future<bool> saveUnsavePost(BuildContext context, String postId) async {
    final result = await _postRepository.saveUnsavePost(postId);
    return result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
        return false;
      },
      (success) {
        return true;
      },
    );
  }

  Future<void> getOtherUserPosts(
    BuildContext context, {
    required int limit,
    required int page,
    required String userId,
  }) async {
    state = state.copyWith(clearOtherUserPosts: true);
    EasyLoading.show(status: 'Loading...');
    final result = await _postRepository.getOtherUserPosts(limit, page, userId);
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        state = state.copyWith(otherUserPosts: success);
      },
    );
  }

  Future<void> getPostComments(
    BuildContext context, {
    required String postId,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _postRepository.getPostComments(postId);
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        state = state.copyWith(comments: success);
      },
    );
  }

  Future<void> postComment(
    BuildContext context, {
    required String postId,
    required String content,
    required bool isAnonymous,
  }) async {
    final result = await _postRepository.createPostComment(
      postId: postId,
      content: content,
      // isAnonymous: isAnonymous,
    );

    result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
      },
      (success) async {
        showCustomSnackBar(
          context,
          message: 'Comment posted successfully',
          type: SnackBarType.success,
        );
        await getPostComments(context, postId: postId);
        await getSinglePost(context, postId);
      },
    );
  }

  Future<void> getCurrentUserSavedPosts(
    BuildContext context, {
    required int limit,
    required int page,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _postRepository.getCurrentUserSavedPosts(limit, page);
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        state = state.copyWith(savedPosts: success);
      },
    );
  }

  Future<bool> likeUnlikeComment(BuildContext context, String commentId) async {
    final result = await _postRepository.likeUnlikeComment(commentId);
    return result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
        return false;
      },
      (success) {
        return true;
      },
    );
  }

  Future<bool> saveUnsaveComment(BuildContext context, String commentId) async {
    final result = await _postRepository.saveUnsaveComment(commentId);
    return result.fold(
      (failure) {
        showCustomSnackBar(context, message: failure.message);
        return false;
      },
      (success) {
        return true;
      },
    );
  }
}
