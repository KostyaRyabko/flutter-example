import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/models/radio_button_model.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/pop_close_button.dart';
import 'package:toast/style/color_constants.dart';

import 'images_bottom_sheet.dart';

class BlockBottomSheet extends StatefulWidget {
  final List<RadioButtonModel> bottomSheetList;
  final String title;
  final bool isShowBottomContainer;
  final bool isShowCloseButton;
  final bool isShowSearchBar;
  final bool isMultiSelect;
  final bool isAttachFile;
  final int columns;
  final Function(List<RadioButtonModel>) onResult;

  const BlockBottomSheet({
    super.key,
    required this.bottomSheetList,
    this.isShowBottomContainer = true,
    this.isShowCloseButton = true,
    this.isShowSearchBar = false,
    required this.title,
    this.isMultiSelect = false,
    this.isAttachFile = false,
    required this.onResult,
    this.columns = 2,
  });

  @override
  State<BlockBottomSheet> createState() => _BlockBottomSheetState();
}

class _BlockBottomSheetState extends State<BlockBottomSheet> {
  final _aboutController = TextEditingController();
  String _about = '';
  StateSetter? _setStateSB;
  List<RadioButtonModel> result = [];
  final int _imagesCount = 4;
  List<Uint8List> _mediaList = [];

  @override
  void dispose() {
    _aboutController.dispose();
    super.dispose();
  }

  _checkBoxAction(int index) {
    _setStateSB!(() {
      widget.bottomSheetList[index].isChecked =
          !widget.bottomSheetList[index].isChecked;
    });
    if (widget.bottomSheetList[index].isChecked) {
      result.add(widget.bottomSheetList[index]);

      // widget.onResult(result);
    } else {
      result.remove(widget.bottomSheetList[index]);
      // widget.onResult(result);
    }
  }

  _doneRadioAction() {
    widget.onResult(result);
    if (context.canPop()) {
      context.pop();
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 40.0, left: 20.0, right: 20.0),
      child: MainButton(
        title: '${widget.title}',
        type: ButtonType.textInfoButton,
        height: 56.0,
        onPressedButton: () {
          _doneRadioAction();
        },
      ),
    );
  }

  Widget _listRadio(ScrollController scrollController, StateSetter setStateSB) {
    return Column(
      children: [
        _topContainer(),
        Text(
          "What's happened?",
          style: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.3,
          ),
        ),
        Text(
          'We will block accounts that violate policies',
          style: TextStyle(
            fontSize: 12.0,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.3,
            color: ColorConstants.secondaryTextColor,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Center(
            child: Padding(
              padding: EdgeInsets.only(top: 20.0),
              child: ListView.builder(
                itemCount: widget.bottomSheetList.length,
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: InkWell(
                      onTap: () {
                        if (widget.bottomSheetList[index].isChecked) {
                          _checkBoxAction(index);
                        } else {
                          if (widget.isMultiSelect) {
                            _checkBoxAction(index);
                          } else {
                            if (result.length == 1) return;
                            _checkBoxAction(index);
                          }
                        }
                      },
                      child: Container(
                        height: 56.0,
                        decoration: BoxDecoration(
                          color: ColorConstants.backgroundSurfaceColor,
                          borderRadius: BorderRadius.circular(16.0),
                          border:
                              widget.bottomSheetList[index].isChecked
                                  ? Border.all(
                                    width: 1.0,
                                    color: ColorConstants.iconTertiaryColor,
                                  )
                                  : null,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                widget.bottomSheetList[index].name,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: ColorConstants.mainTextColor,
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 20.0),
                              child:
                                  widget.bottomSheetList[index].iconWidget ??
                                  Container(
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      color:
                                          widget
                                                  .bottomSheetList[index]
                                                  .isChecked
                                              ? ColorConstants
                                                  .customCheckBoxFillColor
                                              : Colors.transparent,
                                      shape: BoxShape.circle,
                                      border:
                                          !widget
                                                  .bottomSheetList[index]
                                                  .isChecked
                                              ? Border.all(
                                                color:
                                                    ColorConstants
                                                        .iconMainColor,
                                                width: 1,
                                              )
                                              : null,
                                    ),
                                    child:
                                        widget.bottomSheetList[index].isChecked
                                            ? Icon(
                                              Icons.check,
                                              size: 12.0,
                                              color: Colors.white,
                                            )
                                            : null,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: DottedBorder(
            borderType: BorderType.RRect,
            radius: Radius.circular(16),
            strokeCap: StrokeCap.round,
            padding: EdgeInsets.zero,
            color: ColorConstants.borderButtonColor,
            dashPattern: [4, 4],
            strokeWidth: 2,
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(16.0)),
              child: Container(
                height: 182.0,
                color: Colors.white,
                child: Column(
                  children: [
                    TextField(
                      autocorrect: false,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        hintText: 'Write about you here',
                      ),

                      maxLines: 5,
                      textAlign: TextAlign.left,
                      keyboardType: TextInputType.text,
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w400,
                        color: ColorConstants.secondaryTextColor,
                      ),
                      onChanged: (text) {
                        setState(() {
                          _about = text;
                        });
                      },
                      onTapOutside: (_) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                    ),
                    Text('${_about.length.toString()} / 150'),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (widget.isAttachFile)
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (BuildContext context) {
                  return ImagesBottomSheet(
                    title: 'Attach file',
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
            child: Container(
              margin: EdgeInsets.only(top: 15.0),
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: DottedBorder(
                borderType: BorderType.RRect,
                radius: Radius.circular(16),
                strokeCap: StrokeCap.round,
                padding: EdgeInsets.zero,
                color: ColorConstants.borderButtonColor,
                dashPattern: [4, 4],
                strokeWidth: 2,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(16.0)),
                  child: Container(
                    width: double.infinity,
                    color: Colors.white,
                    child: Column(
                      children: [
                        Container(
                          alignment: Alignment.centerLeft,
                          padding: EdgeInsets.all(10.0),
                          child: Text('Attach file (mp3, png, jpg)'),
                        ),
                        _mediaList.isNotEmpty
                            ? Column(
                              children: [
                                Divider(),
                                Container(
                                  padding: EdgeInsets.only(
                                    left: 15.0,
                                    right: 15.0,
                                    // bottom: 15.0,
                                    // top: 5.0
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: SizedBox(
                                    height:
                                        ((_mediaList.length / 4).ceil()) * 40,
                                    child: GridView.builder(
                                      itemCount:
                                          _mediaList.isNotEmpty
                                              ? _mediaList.length
                                              : _imagesCount,
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            mainAxisSpacing: 10.0,
                                            crossAxisSpacing: 10.0,
                                            childAspectRatio: 0.83,
                                            crossAxisCount: 5,
                                          ),
                                      itemBuilder: (
                                        BuildContext context,
                                        int index,
                                      ) {
                                        return _mediaList.isNotEmpty
                                            ? Image.memory(
                                              _mediaList[index],
                                              fit: BoxFit.cover,
                                              width: 50,
                                              height: 50,
                                            )
                                            : Container();
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            )
                            : Container(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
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
                return _listRadio(scrollController, setStateSB);
              },
            ),
            _bottomContainer(),
          ],
        );
      },
    );
  }
}
