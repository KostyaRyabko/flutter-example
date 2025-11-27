import 'package:flutter/material.dart';
import 'package:toast/models/radio_button_model.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/main_radio_buttons.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/style/color_constants.dart';

class ReligionSurveyScreen extends StatefulWidget {
  final TabController tabController;
  const ReligionSurveyScreen({super.key, required this.tabController});

  @override
  State<ReligionSurveyScreen> createState() => _ReligionSurveyScreenState();
}

class _ReligionSurveyScreenState extends State<ReligionSurveyScreen> {
  List<RadioButtonModel> religionResult = [];
  final List<RadioButtonModel> items = [
    RadioButtonModel('Agnostic'),
    RadioButtonModel('Atheist'),
    RadioButtonModel('Buddhist'),
    RadioButtonModel('Catholic'),
    RadioButtonModel('Christian'),
    RadioButtonModel('Hindu'),
    RadioButtonModel('Jain'),
    RadioButtonModel('Jewish'),
    RadioButtonModel('Mormon'),
    RadioButtonModel('Muslim'),
    RadioButtonModel('Sikh'),
    RadioButtonModel('Zoroastrian'),
    RadioButtonModel('Spiritual'),
    RadioButtonModel('Other'),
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
                PageTitle(title: 'Your religion'),
                MainRadioButtons(
                  items: items,
                  isMultiSelect: true,
                  columns: 2,
                  onResult: (res) {},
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
