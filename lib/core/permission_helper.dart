import 'package:permission_handler/permission_handler.dart';

class PermissionService {

  static Future<bool> cameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  static Future<bool> galleryPermission() async {
    final status = await Permission.photos.request();
    return status.isGranted;
  }
}