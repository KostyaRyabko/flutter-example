import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:toast/singletons/camera_service_singletone.dart';

mixin CameraMixin<T extends StatefulWidget> on State<T> {
  CameraController? cameraController;
  bool cameraWasInitialized = false;
  bool cameraControllerReady = false;
  bool _cameraPermissionsStatus = false;
  final cameraHelper = CameraServiceSingleton();

  Future<bool> initCameraController(CameraLensDirection direction) async {
    _cameraPermissionsStatus =
        await CameraServiceSingleton.requestCameraPermission();
    if (!_cameraPermissionsStatus) {
      // ignore: use_build_context_synchronously
      // showAlertDialogAboutPermissionProblem(context);
      cameraWasInitialized = true;
      return false;
    }
    cameraController = await cameraHelper.getCameraController(direction);
    cameraWasInitialized = true;
    if (cameraController != null) {
      cameraControllerReady = true;
      return true;
    }
    return false;
  }

  // void showAlertDialogAboutPermissionProblem(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: const Text('Issue with camera permissions!'),
  //         content: Text(
  //           'Unable to access the camera. Please check system settings.',
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () {
  //               openAppSettings();
  //             },
  //             child: const Text('Go to settings'),
  //           ),

  //         ],
  //       );
  //     },
  //   );
  // }
}
