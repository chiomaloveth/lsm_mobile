import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_client.g.dart';

@RestApi()
abstract class ProfileClient {
  factory ProfileClient(Dio dio, {String? baseUrl}) = _ProfileClient;

  @GET("/follows/user-stats/{id}")
  Future<HttpResponse<dynamic>> getUserStats({@Path("id") required String id});

  // get followers localhost:8000/api/v1/follows/followers?limit=10&page=1
  @GET("/follows/followers")
  Future<HttpResponse> getFollowers({
    @Query("limit") required int limit,
    @Query("page") required int page,
  });

  // get following localhost:8000/api/v1/follows/following?limit=10&page=1
  @GET("/follows/following")
  Future<HttpResponse> getFollowing({
    @Query("limit") required int limit,
    @Query("page") required int page,
  });
}
