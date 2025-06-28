import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:talker/talker.dart';

class AppImagePicker {
  //TODO return single image file
  Future<XFile> pickImage() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image == null) return XFile('');
      return XFile(image.path);
    } catch (e) {
      Talker().error(e.toString());
      rethrow;
    }
  }
}
