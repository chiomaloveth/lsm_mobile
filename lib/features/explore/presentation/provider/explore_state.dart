import 'package:lsm_app/features/explore/model/explore_users.dart';
import 'package:lsm_app/features/explore/model/trending_categories.dart';

class ExploreState {
  final List<TrendingCategory> exploreCategories;
  final List<ExploreUser> exploreUsers;
  final List<ExploreUser> searchUsersResult;

  ExploreState({
    this.exploreCategories = const [],
    this.exploreUsers = const [],
    this.searchUsersResult = const [],
  });

  ExploreState copyWith({
    List<TrendingCategory>? exploreCategories,
    List<ExploreUser>? exploreUsers,
    List<ExploreUser>? searchUsersResult,
  }) {
    return ExploreState(
      exploreCategories: exploreCategories ?? this.exploreCategories,
      exploreUsers: exploreUsers ?? this.exploreUsers,
      searchUsersResult: searchUsersResult ?? this.searchUsersResult,
    );
  }
}
