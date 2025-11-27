import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/bottom_sheets/images_bottom_sheet.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/style/color_constants.dart';

class UploadImagesScreen extends StatefulWidget {
  final void Function(int)? onNextIndex;
  final TabController tabController;
  const UploadImagesScreen({
    super.key,
    this.onNextIndex,
    required this.tabController,
  });

  @override
  State<UploadImagesScreen> createState() => _UploadImagesScreenState();
}

class _UploadImagesScreenState extends State<UploadImagesScreen> {
  final int _imagesCount = 4;
  List<Uint8List> _mediaList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          MainBackground(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 60.0, bottom: 30.0),
                  child: Row(
                    children: [
                      InkWell(
                        child: BackIconButton(),
                        onTap: () {
                          widget.tabController.animateTo(
                            widget.tabController.index - 1,
                          );
                        },
                      ),
                      ProgressBar(
                        currentIndex: widget.tabController.index,
                        maxSteps: widget.tabController.length,
                      ),
                      Text(
                        'Skip',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.textInfoOrangeColor,
                        ),
                      ),
                    ],
                  ),
                ),
                PageTitle(
                  title: 'Upload your images',
                  description:
                      'Show your hobbies, vibes to epress yourself better',
                ),

                Flexible(
                  child: InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (BuildContext context) {
                          return ImagesBottomSheet(
                            title: 'Your photos',
                            isMultiSelect: true,
                            isShowBottomContainer: true,
                            onResult: (image) {
                              if (image.isNotEmpty) {
                                setState(() {
                                  _mediaList = image;
                                });
                              }
                            },
                          );
                        },
                      );
                    },
                    child: GridView.builder(
                      itemCount:
                          _mediaList.isNotEmpty
                              ? _mediaList.length
                              : _imagesCount,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        mainAxisSpacing: 10.0,
                        crossAxisSpacing: 10.0,
                        childAspectRatio: 0.83,
                        crossAxisCount: 2,
                      ),
                      itemBuilder: (BuildContext context, int index) {
                        return _mediaList.isNotEmpty
                            ? Stack(
                              alignment: Alignment.center,
                              children: [
                                Positioned.fill(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16.0),
                                    ),
                                    child: Image.memory(
                                      _mediaList[index],
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.bottomRight,
                                  child: Padding(
                                    padding: EdgeInsets.only(right: 8, bottom: 8),
                                    child: SvgPicture.asset(
                                      'assets/images/edit_icon.svg',
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.bottomLeft,
                                  child: Padding(
                                    padding: EdgeInsets.only(left: 8, bottom: 8),
                                    child: SvgPicture.asset(
                                      'assets/images/delete_icon.svg',
                                    ),
                                  ),
                                ),
                              ],
                            )
                            : DottedBorder(
                              borderType: BorderType.RRect,
                              radius: Radius.circular(16),
                              strokeCap: StrokeCap.round,
                              padding: EdgeInsets.zero,
                              color: ColorConstants.borderButtonColor,
                              dashPattern: [4, 4],
                              strokeWidth: 2,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    width: 60.0,
                                    height: 60.0,
                                    'assets/images/image_icon.svg',
                                  ),
                                ),
                              ),
                            );
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40.0, top: 10.0),
                  child: MainButton(
                    title: 'Next',
                    onPressedButton: () {
                      widget.tabController.animateTo(
                        widget.tabController.index + 1,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
