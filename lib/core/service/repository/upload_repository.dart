import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lsm_app/core/error/failure.dart';

abstract class UploadRepository {
  /// Uploads an image to the server and returns the URL of the image.
  ///
  /// [path] is the path of the image to upload.
  ///
  /// Returns the URL of the image or a [Failure] if the upload fails.
  Future<Either<Failure, String>> uploadImage(XFile path);
}
