import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/models/radio_button_model.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/pop_close_button.dart';
import 'package:toast/style/color_constants.dart';

class RadioBottomSheet extends StatefulWidget {
  final List<RadioButtonModel> bottomSheetList;
  final String title;
  final bool isShowBottomContainer;
  final bool isShowCloseButton;
  final bool isShowSearchBar;
  final bool isMultiSelect;
  final int columns;
  final Function(List<RadioButtonModel>) onResult;
  const RadioBottomSheet({
    super.key,
    required this.bottomSheetList,
    this.isShowBottomContainer = true,
    this.isShowCloseButton = true,
    this.isShowSearchBar = false,
    required this.title,
    this.isMultiSelect = false,
    required this.onResult,
    this.columns = 2,
  });

  @override
  State<RadioBottomSheet> createState() => _RadioBottomSheetState();
}

class _RadioBottomSheetState extends State<RadioBottomSheet> {

  StateSetter? _setStateSB;

  List<RadioButtonModel> result = [];

  _checkBoxAction(int index) {
    _setStateSB!(() {
      widget.bottomSheetList[index].isChecked =
          !widget.bottomSheetList[index].isChecked;
    });
    // setState(() {
    //   widget.bottomSheetList[index].isChecked =
    //       !widget.bottomSheetList[index].isChecked;
    // });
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: MainButton(
              width: 68.0,
              height: 40.0,
              buttonFontSize: 14.0,
              buttonFontWeight: FontWeight.w600,
              title: 'Done',
              isShadow: false,
              type: ButtonType.enabledButton,
              onPressedButton: () {
                _doneRadioAction();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _listRadio(ScrollController scrollController, StateSetter setStateSB) {
    return Column(
      children: [
        _topContainer(),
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
                                          widget.bottomSheetList[index].isChecked
                                              ? ColorConstants
                                                  .customCheckBoxFillColor
                                              : Colors.transparent,
                                      shape: BoxShape.circle,
                                      border:
                                          !widget.bottomSheetList[index].isChecked
                                              ? Border.all(
                                                color:
                                                    ColorConstants.iconMainColor,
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
            if (widget.isShowBottomContainer) _bottomContainer(),
          ],
        );
      },
    );
  }
}
