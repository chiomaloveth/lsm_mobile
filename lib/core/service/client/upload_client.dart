import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'upload_client.g.dart';

@RestApi()
abstract class UploadClient {
  factory UploadClient(Dio dio) = _UploadClient;
  @POST("/services/upload-file")
  Future<HttpResponse> uploadImage(@Body() FormData formData);
}
