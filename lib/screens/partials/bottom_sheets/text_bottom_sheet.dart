import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/pop_close_button.dart';
import 'package:toast/style/color_constants.dart';

class TextBottomSheet extends StatefulWidget {
  final String question;
  final String title;
  final String bottomButtonTitle;
  final bool isShowBottomContainer;
  final bool isShowCloseButton;
  final bool isShowBackButton;

  final Function(String) onResult;
  const TextBottomSheet({
    super.key,
    required this.question,
    this.isShowBottomContainer = true,
    this.isShowCloseButton = true,
    required this.title,
    required this.onResult,
    this.bottomButtonTitle = 'Save',
    this.isShowBackButton = false,
  });

  @override
  State<TextBottomSheet> createState() => _TextBottomSheetState();
}

class _TextBottomSheetState extends State<TextBottomSheet> {
  final _answerController = TextEditingController();
  String _answer = '';

  @override
  void dispose() {
    _answerController.dispose();
    super.dispose();
  }

  _doneListAction() {
    widget.onResult(_answer);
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
            widget.isShowBackButton
                ? MainButton(
                  title: 'Back',
                  width: 68.0,
                  height: 40.0,
                  buttonFontSize: 14.0,
                  buttonFontWeight: FontWeight.w600,
                  isShadow: false,
                  type: ButtonType.outlineButton,
                  onPressedButton: () {
                    if (context.canPop()) {
                      context.pop();
                    }
                  },
                )
                : Container(),
            MainButton(
              width: 120.0,
              height: 40.0,
              buttonFontSize: 14.0,
              buttonFontWeight: FontWeight.w600,
              title: widget.bottomButtonTitle,
              isShadow: false,
              type: ButtonType.enabledButton,
              onPressedButton: () {
                _doneListAction();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _textSheet(ScrollController scrollController) {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _topContainer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  Text(
                    widget.question,
                    style: TextStyle(
                      color: ColorConstants.mainTextColor,
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 90.0),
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
                                    _answer = text;
                                  });
                                },
                                onTapOutside: (event) {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                              ),
                              Text('${_answer.length.toString()} / 150'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        DraggableScrollableSheet(
          initialChildSize: 0.95,
          maxChildSize: 0.95,
          minChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) {
            return _textSheet(scrollController);
          },
        ),
        if (widget.isShowBottomContainer) _bottomContainer(),
      ],
    );
  }
}
