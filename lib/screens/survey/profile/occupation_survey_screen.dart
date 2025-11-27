import 'package:flutter/material.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/input_text.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/style/color_constants.dart';

class OccupationSurveyScreen extends StatefulWidget {
  final TabController tabController;
  const OccupationSurveyScreen({super.key, required this.tabController});

  @override
  State<OccupationSurveyScreen> createState() => _OccupationSurveyScreenState();
}

class _OccupationSurveyScreenState extends State<OccupationSurveyScreen> {
  final _occupationController = TextEditingController();
  String occupation = '';

  @override
  void dispose() {
    _occupationController.dispose();
    super.dispose();
  }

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
                PageTitle(title: 'Your occupation'),
                Spacer(),
                InputText(
                  textEditingController: _occupationController,
                  hintText: 'Enter...',
                  textAlign: TextAlign.center,
                  onChanged: (text) {
                    setState(() {
                      occupation = text;
                    });
                  },
                ),
                Spacer(flex: 4),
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
