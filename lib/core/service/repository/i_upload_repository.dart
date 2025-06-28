import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/error/failure.dart';
import 'package:lsm_app/core/error/failure_handler.dart';
import 'package:lsm_app/core/local_repository/local_storage.dart';
import 'package:lsm_app/core/local_repository/storage_keys.dart';
import 'package:lsm_app/core/service/client/upload_client.dart';
import 'package:lsm_app/core/service/repository/upload_repository.dart';
import 'package:talker/talker.dart';

@LazySingleton(as: UploadRepository)
class IUploadRepository implements UploadRepository {
  IUploadRepository(this._dio, this._localStorage) {
    _uploadClient = UploadClient(_dio);
  }

  final Dio _dio;
  final LocalStorage _localStorage;
  late final UploadClient _uploadClient;

  @override
  Future<Either<Failure, String>> uploadImage(XFile path) async {
    try {
      Talker().info('Uploading image start', path.path);
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return FailureHandler.handleException(Exception('No token found'));
      }

      final file = await MultipartFile.fromFile(path.path);
      final formData = FormData.fromMap({'file': file});
      Talker().info('File', formData.fields);
      final response = await _uploadClient.uploadImage(formData);
      return right(response.data['url']);
    } catch (e) {
      return FailureHandler.handleException(e);
    }
  }
}
