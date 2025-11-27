import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/style/color_constants.dart';

class AboutSurveyScreen extends StatefulWidget {
  final TabController tabController;
  const AboutSurveyScreen({super.key, required this.tabController});

  @override
  State<AboutSurveyScreen> createState() => _AboutSurveyScreenState();
}

class _AboutSurveyScreenState extends State<AboutSurveyScreen> {
  final _aboutController = TextEditingController();
  String _about = '';

  @override
  void dispose() {
    _aboutController.dispose();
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
                Flexible(
                  fit: FlexFit.tight,
                  flex: 10,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 60.0,
                            bottom: 30.0,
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
                        PageTitle(
                          title: 'Introduce about yourself',
                          description:
                              'Only a avatar can’t tell exactly who you are. Let\’s write something to express yourself more',
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 80.0),
                          child: DottedBorder(
                            borderType: BorderType.RRect,
                            radius: Radius.circular(16),
                            strokeCap: StrokeCap.round,
                            padding: EdgeInsets.zero,
                            color: ColorConstants.borderButtonColor,
                            dashPattern: [4, 4],
                            strokeWidth: 2,
                            child: ClipRRect(
                              borderRadius: BorderRadius.all(
                                Radius.circular(16.0),
                              ),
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
                                          _about = text;
                                        });
                                      },
                                      onTapOutside: (_) {
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                    ),
                                    Text('${_about.length.toString()} / 150'),
                                  ],
                                ),
                              ),
                            ),
                          ),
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
                        _about == ''
                            ? ButtonType.disableButton
                            : ButtonType.enabledButton,
                    onPressedButton:
                        _about != ''
                            ? () {
                              FocusManager.instance.primaryFocus?.unfocus();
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
