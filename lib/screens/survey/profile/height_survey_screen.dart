import 'package:flutter/material.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/height_scroll_picker.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/style/color_constants.dart';

class HeightSurveyScreen extends StatefulWidget {
  final TabController tabController;
  const HeightSurveyScreen({super.key, required this.tabController});

  @override
  State<HeightSurveyScreen> createState() => _HeightSurveyScreenState();
}

class _HeightSurveyScreenState extends State<HeightSurveyScreen> {
  String _stringHeight = '---- ---';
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
                PageTitle(title: 'Your height'),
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
                      _stringHeight,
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
                        child: HeightScrollPicker(
                          itemExtent: 32.0,
                          onSelectedItemChanged: (height) {
                            setState(() {
                              _stringHeight = height;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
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
