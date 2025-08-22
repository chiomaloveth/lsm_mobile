import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'explore_client.g.dart';

@RestApi()
abstract class ExploreClient {
  factory ExploreClient(Dio dio, {String? baseUrl}) = _ExploreClient;

  @GET('/post/trending-categories')
  Future<HttpResponse<dynamic>> getTrendingCategories(
    @Query('limit') int limit,
    @Query('page') int page,
  );

  @GET('/explore/{userRole}/explore-users')
  // user, therapist, counsellor
  Future<HttpResponse<dynamic>> getExploreUsers(
    @Path('userRole') String userRole,
  );

  @GET("/explore/{userRole}/search-users/{searchQuery}")
  Future<HttpResponse<dynamic>> searchUsers(
    @Path('searchQuery') String searchQuery,
    @Path('userRole') String userRole,
  );
}
