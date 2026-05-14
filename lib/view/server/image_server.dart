import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ImageService {   //select image
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickFromGallery() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (picked != null) {
      return File(picked.path);
    }
    return null;
  }

  Future<File?> pickFromCamera() async {
    final picked = await _picker.pickImage(
      source: ImageSource.camera,
    );

    if (picked != null) {
      return File(picked.path);
    }
    return null;
  }
}