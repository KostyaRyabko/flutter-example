import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/helpers/check_permissions.dart';
import 'package:toast/mixins/camera_mixin.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/pop_close_button.dart';
import 'package:toast/style/color_constants.dart';

class ImagesBottomSheet extends StatefulWidget {
  final String title;
  final bool isShowBottomContainer;
  final bool isShowCloseButton;
  final bool isShowSearchBar;
  final bool isMultiSelect;
  final bool isUseCamera;
  final Function(List<Uint8List>) onResult;
  const ImagesBottomSheet({
    super.key,
    this.isShowBottomContainer = true,
    this.isShowCloseButton = true,
    this.isShowSearchBar = false,
    required this.title,
    this.isMultiSelect = false,
    required this.onResult,
    this.isUseCamera = false,
  });

  @override
  State<ImagesBottomSheet> createState() => _ImagesBottomSheetState();
}

class _ImagesBottomSheetState extends State<ImagesBottomSheet>
    with CameraMixin {
  bool _isGranted = false;
  final List<Uint8List> _mediaList = [];
  int _currentPage = 0;
  int _lastPage = 0;
  List<Uint8List> _selectedImageBytes = [];
  StateSetter? _setStateSB;

  _selectImageAction(Uint8List index) {
    if (_setStateSB != null) {
      _setStateSB!(() {
        if (_selectedImageBytes.asMap().containsValue(index)) {
          _selectedImageBytes.remove(index);
        } else {
          if (widget.isMultiSelect) {
            _selectedImageBytes.add(index);
          } else {
            if (_selectedImageBytes.length == 1) return;
            _selectedImageBytes.add(index);
          }
        }
      });
    }
  }

  _doneImageAction() {
    PhotoManager.clearFileCache();
    widget.onResult(_selectedImageBytes);
    if (context.canPop()) {
      context.pop();
    }
  }

  Future<void> fetchMedia() async {
    _lastPage = _currentPage;
    if (widget.isUseCamera) {
      final camera =
          (await rootBundle.load(
            'assets/images/photo_camera.png',
          )).buffer.asUint8List();
      _mediaList.add(camera);
    }
    List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
      onlyAll: true,
    );
    List<AssetEntity> mediaList = await albums[0].getAssetListPaged(
      page: _currentPage,
      size: 60,
    );
    List<Uint8List> tempBytes = [];
    for (var i = 0; i < mediaList.length; i++) {
      if (mediaList[i].type != AssetType.video) {
        final res = await mediaList[i].thumbnailDataWithSize(
          ThumbnailSize(200, 200),
        );
        if (res != null) {
          tempBytes.add(res);
        }
      }
    }
    if (_setStateSB != null && mounted) {
      _setStateSB!(() {
        _mediaList.addAll(tempBytes);
        _currentPage++;
      });
    }
  }

  handleScrollEvent(ScrollNotification scroll) {
    if (scroll.metrics.pixels / scroll.metrics.maxScrollExtent > 0.33) {
      if (_currentPage != _lastPage) {
        fetchMedia();
      }
    }
  }

  Widget _topContainer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 55.0,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(32.0),
              topRight: Radius.circular(32.0),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(right: 25.0),
            child: Row(
              children: [
                widget.isShowCloseButton ? PopCloseButton() : Container(),
                Expanded(
                  child: Center(
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        color: ColorConstants.mainTextColor,
                        fontSize: 20.0,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Divider(),
      ],
    );
  }

  Widget _bottomContainer() {
    return Container(
      width: double.infinity,
      height: 86.0,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 10.0,
            offset: Offset(0, -2.0),
            spreadRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(right: 20.0, left: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: ColorConstants.customCheckBoxFillColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, size: 12.0, color: Colors.white),
                ),
                SizedBox(width: 8.0),
                Text(
                  '${_selectedImageBytes.length} selected',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w400,
                    color: ColorConstants.mainTextColor,
                  ),
                ),
              ],
            ),
            MainButton(
              width: 68.0,
              height: 40.0,
              buttonFontSize: 14.0,
              buttonFontWeight: FontWeight.w600,
              title: 'Done',
              isShadow: false,
              type: ButtonType.enabledButton,
              onPressedButton: () {
                _doneImageAction();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _listImages() {
    return _isGranted
        ? NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification scroll) {
            handleScrollEvent(scroll);
            return true;
          },
          child: Column(
            children: [
              _topContainer(),
              Padding(
                padding: const EdgeInsets.only(
                  left: 20.0,
                  bottom: 20.0,
                  top: 10.0,
                ),
                child: Row(
                  children: [Text('Resents'), Icon(Icons.keyboard_arrow_down)],
                ),
              ),
              Flexible(
                child: GridView.builder(
                  itemCount: _mediaList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    if (widget.isUseCamera && index == 0) {
                      if (!cameraWasInitialized) {
                        return Container();
                      }
                      if (!cameraControllerReady) {
                        // showAlertDialogAboutPermissionProblem(context);
                      }
                      if (cameraController != null &&
                          cameraController!.value.isInitialized) {
                        return InkWell(
                          onTap: () async {
                            if (context.canPop()) {
                              context.pop();
                            }
                           await PhotoManager.clearFileCache();
                            _mediaList.clear();
                            _selectedImageBytes.clear();
                            widget.onResult([]);
                          },
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              AspectRatio(
                                aspectRatio: 1,
                                child: CameraPreview(cameraController!),
                              ),
                              Image.memory(
                                width: 50.0,
                                height: 50.0,
                                _mediaList[index],
                              ),
                            ],
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    }
                    return InkWell(
                      onTap: () {
                        _selectImageAction(_mediaList[index]);
                      },
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.memory(
                              _mediaList[index],
                              fit: BoxFit.cover,
                            ),
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: Padding(
                              padding: EdgeInsets.only(right: 8, top: 8),
                              child: Container(
                                width: 40.0,
                                height: 40.0,
                                decoration: BoxDecoration(
                                  color: Colors.white.withAlpha(50),
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                child: Center(
                                  child: Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      color:
                                          _selectedImageBytes
                                                  .asMap()
                                                  .containsValue(
                                                    _mediaList[index],
                                                  )
                                              ? ColorConstants
                                                  .customCheckBoxFillColor
                                              : Colors.transparent,
                                      shape: BoxShape.circle,
                                      border:
                                          !_selectedImageBytes
                                                  .asMap()
                                                  .containsValue(
                                                    _mediaList[index],
                                                  )
                                              ? Border.all(
                                                color:
                                                    ColorConstants
                                                        .iconMainColor,
                                                width: 1,
                                              )
                                              : null,
                                    ),
                                    child:
                                        _selectedImageBytes
                                                .asMap()
                                                .containsValue(
                                                  _mediaList[index],
                                                )
                                            ? Icon(
                                              Icons.check,
                                              size: 16.0,
                                              color: Colors.white,
                                            )
                                            : null,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        )
        : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Images permission not granted'),
            SizedBox(height: 20.0),
            MainButton(
              title: 'Open settings',
              onPressedButton: () {
                PhotoManager.openSetting();
              },
            ),
          ],
        );
  }

  _checkPhotoPermission() async {
    bool result = await CheckPermissions.getPhotoPermissions();
    if (result) {
      fetchMedia();
      if (_setStateSB != null) {
        _setStateSB!(() {
          _isGranted = true;
        });
      }
    }
  }

  _initCamera() async {
    await initCameraController(CameraLensDirection.front);
    if (mounted) {
      setState(() {
        cameraWasInitialized = true;
      });
    }
  }

  @override
  void initState() {
    _checkPhotoPermission();
    _initCamera();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setStateSB) {
        _setStateSB = setStateSB;
        return Stack(
          alignment: Alignment.bottomCenter,
          children: [
            DraggableScrollableSheet(
              initialChildSize: 0.95,
              maxChildSize: 0.95,
              minChildSize: 0.95,
              expand: false,
              builder: (context, scrollController) {
                return _listImages();
              },
            ),
            if (widget.isShowBottomContainer) _bottomContainer(),
          ],
        );
      },
    );
  }
}
