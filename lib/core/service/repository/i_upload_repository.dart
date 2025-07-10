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
import 'package:logger/logger.dart';

@LazySingleton(as: UploadRepository)
class IUploadRepository implements UploadRepository {
  IUploadRepository(this._dio, this._localStorage) {
    _uploadClient = UploadClient(_dio);
  }

  final Dio _dio;
  final LocalStorage _localStorage;
  late final UploadClient _uploadClient;

  String _getFileExtension(String filePath) {
    final parts = filePath.split('.');
    return parts.length > 1 ? parts.last : '';
  }

  String _getMimeType(String extension) {
    // Remove the dot if it exists
    final ext = extension.startsWith('.') ? extension.substring(1) : extension;
    switch (ext.toLowerCase()) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'mp4':
        return 'video/mp4';
      case 'mov':
        return 'video/quicktime';
      default:
        return 'application/octet-stream';
    }
  }

  @override
  Future<Either<Failure, String>> uploadImage(XFile path) async {
    try {
      Logger().i('Uploading image start, ${path.path}');
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return FailureHandler.handleException(Exception('No token found'));
      }
      final fileData = File(path.path);
      Logger().i('File extension: ${_getFileExtension(fileData.path)}');
      Logger().i(
        'File mime type: ${_getMimeType(_getFileExtension(fileData.path))}',
      );
      final file = await MultipartFile.fromFile(
        path.path,
        contentType: DioMediaType.parse(
          _getMimeType(_getFileExtension(fileData.path)),
        ),
      );
      final formData = FormData.fromMap({'file': file});
      Logger().i('File, ${formData.fields}');
      final response = await _uploadClient.uploadImage(formData);
      return right(response.data['url']);
    } catch (e) {
      return FailureHandler.handleException(e);
    }
  }
}
