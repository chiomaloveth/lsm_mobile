import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/injection/injection.dart';
import 'package:lsm_app/core/utils/custom_snack_bar.dart';
import 'package:lsm_app/features/explore/presentation/provider/explore_state.dart';
import 'package:lsm_app/features/explore/repository/explore_repository.dart';

final exploreProvider = StateNotifierProvider<ExploreProvider, ExploreState>(
  (ref) => sl<ExploreProvider>(),
);

@injectable
class ExploreProvider extends StateNotifier<ExploreState> {
  ExploreProvider(this.repository) : super(ExploreState());

  final ExploreRepository repository;

  Future<void> getTrendingCategories(BuildContext context) async {
    final result = await repository.getTrendingCategories(limit: 10, page: 1);
    result.fold(
      (failure) => showCustomSnackBar(
        context,
        message: failure.message,
        type: SnackBarType.error,
      ),
      (data) => state = ExploreState(exploreCategories: data.data),
    );
  }

  Future<void> getExploreUsers(BuildContext context, String userRole) async {
    state = state.copyWith(exploreUsers: []);
    EasyLoading.show();
    final result = await repository.getExploreUsers(userRole: userRole);
    EasyLoading.dismiss();
    result.fold(
      (failure) => showCustomSnackBar(
        context,
        message: failure.message,
        type: SnackBarType.error,
      ),
      (data) => state = ExploreState(exploreUsers: data.data),
    );
  }

  Future<void> searchUsers(
    BuildContext context, {
    required String userRole,
    required String query,
  }) async {
    state = state.copyWith(searchUsersResult: []);
    EasyLoading.show();
    final result = await repository.searchUsers(
      userRole: userRole,
      searchQuery: query,
    );
    EasyLoading.dismiss();
    result.fold(
      (failure) => showCustomSnackBar(
        context,
        message: failure.message,
        type: SnackBarType.error,
      ),
      (data) => state = ExploreState(searchUsersResult: data.data),
    );
  }
}
