import 'package:flutter/material.dart';
import 'package:toast/constants/constants.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/custom_cupertino_date_picker.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/style/color_constants.dart';

class SurveyAgeScreen extends StatefulWidget {
  final void Function(int)? onNextIndex;
  final TabController tabController;
  const SurveyAgeScreen({
    super.key,
    this.onNextIndex,
    required this.tabController,
  });

  @override
  State<SurveyAgeScreen> createState() => _SurveyAgeScreenState();
}

class _SurveyAgeScreenState extends State<SurveyAgeScreen> {
  late final DateTime _minDate;
  late final DateTime _maxDate;
  DateTime _selectedDate = DateTime(2000, 10, 9);
  String _stringDate = '--/--/--';
  bool _isCheckBox = false;

  @override
  void initState() {
    super.initState();
    final currentDate = DateTime.now();
    _minDate = DateTime(
      currentDate.year - 100,
      currentDate.month,
      currentDate.day,
    );
    _maxDate = DateTime(
      currentDate.year - 18,
      currentDate.month,
      currentDate.day,
    );
    // _selectedDate = _maxDate;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
                          padding: const EdgeInsets.only(top: 60.0, bottom: 40.0),
                          child: Row(
                            children: [
                              InkWell(child: BackIconButton(), onTap: () {}),
                              ProgressBar(
                                currentIndex: widget.tabController.index,
                                maxSteps: widget.tabController.length,
                              ),
                            ],
                          ),
                        ),
                        PageTitle(
                          title: 'When’s your birthday?',
                          description:
                              'Toast is living dating app for adult people, so you much be 18+ to join with us',
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 60.0, bottom: 10.0),
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: ColorConstants.iconSeconddaryColor,
                                width: 1,
                              ),
                              borderRadius: BorderRadius.all(Radius.circular(14.0)),
                            ),
                            height: 52.0,
                            width: double.infinity,
                            child: Text(
                              _stringDate,
                              style: TextStyle(
                                color: ColorConstants.mainTextColor,
                    
                                fontSize: 16.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 272,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                height: 32,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                              Center(
                                child: CustomCupertinoDatePicker(
                                  itemExtent: 32,
                                  minDate: _minDate,
                                  maxDate: _maxDate,
                                  selectedDate: _selectedDate,
                                  selectionOverlay: Container(),
                                  selectedStyle: const TextStyle(
                                    fontFamily: Constants.sanFranciscoFontFamily,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  unselectedStyle: TextStyle(
                                    fontFamily: Constants.sanFranciscoFontFamily,
                                    color: Colors.grey[800],
                                    fontSize: 14,
                                  ),
                                  disabledStyle: TextStyle(
                                    fontFamily: Constants.sanFranciscoFontFamily,
                                    color: Colors.red[400],
                                    fontSize: 18,
                                  ),
                                  onSelectedItemChanged: (date) {
                                    setState(() {
                                      _stringDate =
                                          '${date.month.toString()}/${date.day.toString()}/${date.year.toString()}';
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Don’t show age on my profile'),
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

                      ],
                    ),
                  ),
                ),
                                        Padding(
                          padding: const EdgeInsets.only(bottom: 40.0, top: 10.0),
                          child: MainButton(
                            title: 'Next',
                            type:
                                _stringDate != ''
                                    ? ButtonType.enabledButton
                                    : ButtonType.disableButton,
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
