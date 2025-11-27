import 'package:flutter/material.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/models/radio_button_model.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/screens/partials/main_radio_buttons.dart'
    show MainRadioButtons;

class SurveyRelationshipScreen extends StatefulWidget {
  final void Function(int)? onNextIndex;
  final TabController tabController;
  const SurveyRelationshipScreen({
    super.key,
    this.onNextIndex,
    required this.tabController,
  });

  @override
  State<SurveyRelationshipScreen> createState() =>
      _SurveyRelationshipScreenState();
}

class _SurveyRelationshipScreenState extends State<SurveyRelationshipScreen> {
  List<RadioButtonModel> relationshipResult = [];
  final List<RadioButtonModel> items = [
    RadioButtonModel('Something casual'),
    RadioButtonModel('A long term partner'),
    RadioButtonModel('Online-only connections'),
    RadioButtonModel('A soulmate'),
    RadioButtonModel('An adventure buddy'),
    RadioButtonModel('Friendship'),
    RadioButtonModel('Not sure'),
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
                PageTitle(
                  title: 'What kind of relationship do you want?',
                  description: 'You can choose more than 1',
                  descriptionFontSize: 14.0,
                ),
                MainRadioButtons(
                  isMultiSelect: true,
                  items: items,
                  onResult: (result) {
                    setState(() {
                      relationshipResult = result;
                    });
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40.0, top: 10.0),
                  child: MainButton(
                    title: 'Next',
                    type:
                        relationshipResult.isNotEmpty
                            ? ButtonType.enabledButton
                            : ButtonType.disableButton,
                    onPressedButton:
                        relationshipResult.isNotEmpty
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
