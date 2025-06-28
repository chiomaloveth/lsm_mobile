import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/injection/injection.dart';
import 'package:lsm_app/core/local_repository/local_storage.dart';
import 'package:lsm_app/core/local_repository/storage_keys.dart';
import 'package:lsm_app/core/service/repository/upload_repository.dart';
import 'package:talker/talker.dart';

final uploadProvider = StateNotifierProvider<UploadProvider, String>((ref) {
  return sl<UploadProvider>();
});

@lazySingleton
class UploadProvider extends StateNotifier<String> {
  UploadProvider(this._uploadRepository, this._localStorage) : super('');

  final UploadRepository _uploadRepository;
  final LocalStorage _localStorage;

  Future<void> uploadImage(XFile path) async {
    final result = await _uploadRepository.uploadImage(path);
    result.fold(
      (failure) {
        state = failure.message;
        Talker().error('Upload image failed', failure.message);
      },
      (url) {
        Talker().info('Uploaded image', url);
        state = url;
        _localStorage.setString(key: StorageKeys.imageUrl, value: url);
      },
    );
  }

  Future<String?> getImageFromLocalStorage() async {
    final imageUrl = await _localStorage.getString(key: StorageKeys.imageUrl);
    if (imageUrl != null) {
      state = imageUrl;
    }
    return imageUrl;
  }

  Future<void> clear() async {
    await _localStorage.remove(key: StorageKeys.imageUrl);
    state = '';
  }
}
