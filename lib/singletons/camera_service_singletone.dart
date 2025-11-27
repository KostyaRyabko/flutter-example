import 'dart:io';

import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart' as perm;

class CameraServiceSingleton {
  static final CameraServiceSingleton _singleton =
      CameraServiceSingleton._internal();

  CameraController? _cameraController;
  late bool _cameraReady = false;

  factory CameraServiceSingleton() {
    return _singleton;
  }

  CameraServiceSingleton._internal();

  Future<CameraController?> getCameraController(CameraLensDirection direction) async {
    if (_cameraReady) {
      return _cameraController;
    }

    CameraDescription? frontCamera =
        await CameraServiceSingleton.getCameraLens(direction);

    if (frontCamera == null) {
      return null;
    }

    _cameraController = CameraController(
      frontCamera,
      Platform.isIOS ? ResolutionPreset.high : ResolutionPreset.medium,
      enableAudio: false,
    );

    await _cameraController!.initialize();

    await _cameraController!.setZoomLevel(1.0);

    _cameraReady = true;

    return _cameraController;
  }

  Future<bool> disposeFrontCameraController() async {
    print('DISPOSEFRONTCAMERACONTROLLER:');
    if (_cameraReady) {
      _cameraReady = false;
      await _cameraController!.dispose();
    }
    return _cameraReady;
  }

  static Future<CameraDescription?> getCameraLens(CameraLensDirection direction) async {
    final cameras = await availableCameras();

    final frontCameras = cameras.where(
      (camera) => camera.lensDirection == direction,
    );

    if (frontCameras.isNotEmpty) {
      return frontCameras.first;
    }

    if (cameras.isNotEmpty) {
      return cameras.first;
    }
    // If no front cameras are available, return null
    return null;
  }

  static Future<bool> requestCameraPermission() async {
    bool isPermissionGranted = await perm.Permission.camera.status.isGranted;
    var shouldShowRequestRationale =
        await perm.Permission.camera.shouldShowRequestRationale;
    if (isPermissionGranted) {
      return true;
    }

    if (!shouldShowRequestRationale) {
      var permissionStatus = await perm.Permission.camera.request();
      if (permissionStatus.isPermanentlyDenied) {
        // openAppSettings();
        return false;
      }
    }

    var permissionStatus = await perm.Permission.camera.request();
    return permissionStatus.isGranted;
  }
}
