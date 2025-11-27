import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/mixins/camera_mixin.dart';
import 'package:toast/screens/partials/pop_close_button.dart';
import 'package:toast/screens/partials/color_text_container.dart';
import 'package:toast/singletons/camera_service_singletone.dart';

class SurveyCameraScreen extends StatefulWidget {
  final Function(Uint8List?) onResultPicture;
  const SurveyCameraScreen({super.key, required this.onResultPicture});

  @override
  State<SurveyCameraScreen> createState() => _SurveyCameraScreenState();
}

class _SurveyCameraScreenState extends State<SurveyCameraScreen>
    with CameraMixin {
  bool _flashMode = false;
  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  _initCamera() async {
    await initCameraController(CameraLensDirection.front);
    if (mounted) {
      setState(() {
        cameraWasInitialized = true;
      });
    }
  }

  Future _takePicture() async {
    if (!cameraController!.value.isInitialized) {
      return null;
    }
    if (cameraController!.value.isTakingPicture) {
      return null;
    }
    try {
      XFile picture = await cameraController!.takePicture();
      Uint8List? bytes = await picture.readAsBytes();
      widget.onResultPicture(bytes);
    } on CameraException catch (e) {
      debugPrint('Error occured while taking picture: $e');
      return null;
    }
  }

  Future<void> toggleFlashLight() async {
    //     try {
    //   final isTorchAvailable = await TorchLight.isTorchAvailable();
    //   print('ISTORCHAVAILABLE: ${isTorchAvailable}');
    //   if(isTorchAvailable){
    //   await TorchLight.enableTorch();
    //   }
    // } on Exception catch (e) {
    //   print('EEEEEEEEEEE: ${e}');
    //   // Handle error
    // }
    try {
      if (mounted) {
        print('FLASHMODE: ${_flashMode}');
        if (_flashMode) {
          await cameraController!.setFlashMode(FlashMode.off);
        } else {
          await cameraController!.setFlashMode(FlashMode.torch);
        }
        setState(() {
          _flashMode = !_flashMode;
        });
        print('Flash mode set to ${FlashMode.values}');
      }
    } catch (e) {
      print('E: ${e}');
    }
  }

  Future<void> _toggleCameraLens() async {
    setState(() {
      cameraWasInitialized = false;
    });
    await CameraServiceSingleton().disposeFrontCameraController();
    CameraLensDirection direction =
        cameraController!.value.description.lensDirection;
    if (direction == CameraLensDirection.front) {
      direction = CameraLensDirection.back;
    } else {
      direction = CameraLensDirection.front;
    }
    await initCameraController(direction);
    if (mounted) {
      setState(() {
        cameraWasInitialized = true;
      });
    }
  }

  Widget _cameraDisplayWidget() {
    if (cameraController != null &&
        cameraController!.value.isInitialized &&
        cameraWasInitialized) {
      return CameraPreview(cameraController!);
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    if (!cameraWasInitialized) {
      return Container();
    }

    if (!cameraControllerReady) {
      // showAlertDialogAboutPermissionProblem(context);
    }
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size.width,
            height: size.height,
            child: FittedBox(
              fit: BoxFit.fitHeight,
              child: AlertDialog(
                insetPadding: EdgeInsets.zero,
                titlePadding: EdgeInsets.zero,
                iconPadding: EdgeInsets.zero,
                contentPadding: EdgeInsets.zero,
                actionsPadding: EdgeInsets.zero,
                content: _cameraDisplayWidget(),
              ),
            ),
          ),
          DottedBorder(
            borderType: BorderType.Oval,
            radius: Radius.circular(16),
            strokeCap: StrokeCap.round,
            padding: EdgeInsets.zero,
            color: Colors.white,
            dashPattern: [4, 4],
            strokeWidth: 1,
            child: Container(
              width: size.width * 0.8,
              height: size.height / 2,
              color: Colors.transparent,
            ),
          ),
          Positioned.fill(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(top: 52.0, left: 16.0),
                child: Row(
                  children: [
                    PopCloseButton(
                      backGroundColor: Colors.white.withAlpha(50),
                      iconColor: Colors.white,
                    ),
                    SizedBox(width: 16.0),
                    ColorTextContainer(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w400,
                      text: 'Put your face to center of circle',
                      textColor: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    cameraController!.value.description.lensDirection ==
                            CameraLensDirection.front
                        ? const SizedBox.shrink()
                        : GestureDetector(
                          onTap: () async {
                            await toggleFlashLight();
                          },
                          child: SvgPicture.asset(
                            'assets/images/flash_icon.svg',
                            width: 32.0,
                            height: 32.0,
                          ),
                        ),
                    GestureDetector(
                      onTap: () {
                        _takePicture();
                        if (context.canPop()) {
                          context.pop();
                        }
                      },
                      child: SvgPicture.asset(
                        'assets/images/shot_icon.svg',
                        width: 50.0,
                        height: 50.0,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        _toggleCameraLens();
                      },
                      child: SvgPicture.asset(
                        'assets/images/change_camera_icon.svg',
                        width: 32.0,
                        height: 32.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
