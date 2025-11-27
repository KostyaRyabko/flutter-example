import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/bottom_sheets/images_bottom_sheet.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/screens/survey/register/survey_camera_screen.dart';
import 'package:toast/style/color_constants.dart';

class SurveyUploadAvatarScreen extends StatefulWidget {
  final void Function(int)? onNextIndex;
  final TabController tabController;
  const SurveyUploadAvatarScreen({
    super.key,
    this.onNextIndex,
    required this.tabController,
  });

  @override
  State<SurveyUploadAvatarScreen> createState() =>
      _SurveyUploadAvatarScreenState();
}

class _SurveyUploadAvatarScreenState extends State<SurveyUploadAvatarScreen> {
  Uint8List? _image;
  final double imageWidth = 250;
  final double imageHeigth = 334;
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
                Flexible(
                  fit: FlexFit.tight,
                  flex: 10,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 60.0,
                            bottom: 40.0,
                          ),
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
                            ],
                          ),
                        ),
                        PageTitle(
                          title: 'Upload your avatar',
                          description:
                              'Use the best photo of you because this photo will be the first impression with others',
                          descriptionFontSize: 12.0,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 50.0),
                          child: InkWell(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                builder: (BuildContext context) {
                                  return ImagesBottomSheet(
                                    title: 'Your photos',
                                    isUseCamera: true,
                                    isShowBottomContainer: true,
                                    onResult: (image) {
                                      if (image.isNotEmpty) {
                                        setState(() {
                                          _image = image.first;
                                        });
                                      } else {
                                        showDialog(
                                          context: context,
                                          useSafeArea: false,
                                          builder: (BuildContext context) {
                                            return SurveyCameraScreen(
                                              onResultPicture: (image) {
                                                setState(() {
                                                  if (image != null) {
                                                    _image = image;
                                                  }
                                                });
                                              },
                                            );
                                          },
                                        );
                                      }
                                    },
                                  );
                                },
                              );
                            },
                            child:
                                _image == null
                                    ? DottedBorder(
                                      borderType: BorderType.RRect,
                                      radius: Radius.circular(16),
                                      strokeCap: StrokeCap.round,
                                      padding: EdgeInsets.zero,
                                      color: ColorConstants.borderButtonColor,
                                      dashPattern: [4, 4],
                                      strokeWidth: 2,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(16),
                                        ),
                                        child: Container(
                                          width: imageWidth,
                                          height: imageHeigth,
                                          color: Colors.white,
                                          child: Center(
                                            child: SvgPicture.asset(
                                              width: 60.0,
                                              height: 60.0,
                                              'assets/images/image_icon.svg',
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                    : ClipRRect(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(16),
                                      ),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Image.memory(
                                            _image!,
                                            fit: BoxFit.cover,
                                            width: imageWidth,
                                            height: imageHeigth,
                                          ),
                                          Positioned.fill(
                                            child: Align(
                                              alignment: Alignment.bottomRight,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  bottom: 10.0,
                                                  right: 10.0,
                                                ),
                                                child: SvgPicture.asset(
                                                  'assets/images/edit_icon.svg',
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(60.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/images/warning_icon.svg',
                              ),
                              SizedBox(width: 8.0),
                              Flexible(
                                child: Text(
                                  'Avatar must clear your face',
                                  overflow: TextOverflow.ellipsis,
                                  softWrap: false,
                                  style: TextStyle(
                                    color: ColorConstants.textInfoOrangeColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40.0, top: 20.0),
                  child: MainButton(
                    title: 'Next',
                    type:
                        _image != null
                            ? ButtonType.enabledButton
                            : ButtonType.disableButton,
                    onPressedButton: () {
                      context.go(
                        '${Routes.surveyRegister.path}/${Routes.surveyVerify.path}',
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
