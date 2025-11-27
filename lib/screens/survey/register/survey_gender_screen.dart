import 'package:flutter/material.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/models/radio_button_model.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/bottom_sheets/radio_bottom_sheet.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/screens/partials/main_radio_buttons.dart';
import 'package:toast/style/color_constants.dart';

class SurveyGenderScreen extends StatefulWidget {
  final void Function(int)? onNextIndex;
  final TabController tabController;
  const SurveyGenderScreen({
    super.key,
    this.onNextIndex,
    required this.tabController,
  });

  @override
  State<SurveyGenderScreen> createState() => _SurveyGenderScreenState();
}

class _SurveyGenderScreenState extends State<SurveyGenderScreen> {
  bool _isCheckBox = false;
  List<RadioButtonModel> genderResult = [];
  final List<RadioButtonModel> items = [
    RadioButtonModel('Woman'),
    RadioButtonModel('Men'),
    RadioButtonModel(
      'Other gender',
      iconWidget: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(color: ColorConstants.iconMainColor, width: 1),
        ),
        child: Icon(Icons.add, size: 12.0, color: ColorConstants.iconMainColor),
      ),
    ),
  ];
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
                  padding: const EdgeInsets.only(top: 60.0, bottom: 40.0),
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
                PageTitle(title: 'What’s your gender?'),
                MainRadioButtons(
                  items: items,
                  onResult: (result) {
                    for (var item in result) {
                      print('RESULT: ${item.name}');
                      if (item.iconWidget != null) {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (BuildContext context) {
                            return RadioBottomSheet(
                              title: 'Looking for',
                              bottomSheetList: [
                                RadioButtonModel('Woman'),
                                RadioButtonModel('Men'),
                                RadioButtonModel('Everyone'),
                              ],
                              isShowBottomContainer: true,
                              onResult: (other) {
                                setState(() {
                                  genderResult = other;
                                });
                              },
                            );
                          },
                        );
                      } else {
                        setState(() {
                          genderResult = result;
                        });
                      }
                    }
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Don’t show gender on my profile'),
                    Checkbox(
                      value: _isCheckBox,
                      onChanged: (newValue) {
                        setState(() {
                          _isCheckBox = newValue!;
                        });
                      },

                      fillColor:
                          _isCheckBox
                              ? ColorConstants.checkBoxFillColor
                              : ColorConstants.checkBoxTranparentColor,
                      side: BorderSide(width: 1.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40.0, top: 10.0),
                  child: MainButton(
                    title: 'Next',
                    type:
                        genderResult.isNotEmpty
                            ? ButtonType.enabledButton
                            : ButtonType.disableButton,
                    onPressedButton:
                        genderResult.isNotEmpty
                            ? () {
                              widget.tabController.animateTo(
                                widget.tabController.index + 1,
                              );
                            }
                            : null,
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
