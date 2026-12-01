import 'package:permission_handler/permission_handler.dart';

Future<bool> requestCameraPermission() async {
  // The scanner doesn't request the camera permission, so the app does
  final status = await Permission.camera.request();
  return status.isGranted;
}
