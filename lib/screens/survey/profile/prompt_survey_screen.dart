import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/bottom_sheets/list_bottom_sheet.dart';
import 'package:toast/screens/partials/bottom_sheets/text_bottom_sheet.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/style/color_constants.dart';

class PromptSurveyScreen extends StatefulWidget {
  final TabController tabController;
  const PromptSurveyScreen({super.key, required this.tabController});

  @override
  State<PromptSurveyScreen> createState() => _PromptSurveyScreenState();
}

class _PromptSurveyScreenState extends State<PromptSurveyScreen> {
  final Map<String, dynamic> _promptResultMap = {};
  final List<dynamic> _promptList = [
    Prompt1.values,
    Prompt2.values,
    Prompt3.values,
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
                PageTitle(
                  title: 'Add Prompt',
                  description:
                      'Answer prompt to help other understand more your senses & thoughts. 3 answers required',
                ),
                Flexible(
                  fit: FlexFit.tight,
                  flex: 10,
                  child: SingleChildScrollView(
                    child: Column(
                      children:
                      List.generate(_promptList.length, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 20.0),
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
                              child: InkWell(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    builder: (BuildContext context) {
                                      return ListBottomSheet(
                                        title: 'Select prompt',
                                        isShowBottomContainer: true,
                                        isShowSlectedItems: false,
                                        bottomSheetList: _promptList[index],
                                        onResult: (prompt) {
                                          if (context.canPop()) {
                                            context.pop();
                                          }
                                          if (prompt.isNotEmpty) {
                                            showModalBottomSheet(
                                              context: context,
                                              isScrollControlled: true,
                                              builder: (BuildContext context) {
                                                return TextBottomSheet(
                                                  title: 'Answer prompt',
                                                  question:
                                                      prompt.first.title.toString(),
                                                  isShowBottomContainer: true,
                                                  isShowBackButton: true,
                                                  bottomButtonTitle: 'Save prompt',
                                                  onResult: (answer) {
                                                    if (context.canPop()) {
                                                      context.pop();
                                                    }
                                                    setState(() {
                                                      _promptResultMap[index
                                                          .toString()] = {
                                                        prompt
                                                            .first
                                                            .title
                                                            .toString(): answer,
                                                      };
                                                    });
                                                  },
                                                );
                                              },
                                            );
                                          }
                                        },
                                      );
                                    },
                                  );
                                },
                                child:
                                    _promptResultMap.containsKey(index.toString())
                                        ? Container(
                                          color: Colors.white,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 16.0,
                                                  right: 16.0,
                                                  top: 16.0,
                                                ),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Flexible(
                                                      flex: 12,
                                                      child: Text(
                                                        _promptResultMap[index
                                                                .toString()]
                                                            .keys
                                                            .first,
                                                      ),
                                                    ),
                                                    SvgPicture.asset(
                                                      'assets/images/edit_grey_icon.svg',
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Divider(),
                                              Padding(
                                                padding: const EdgeInsets.all(16.0),
                                                child: Text(
                                                  _promptResultMap[index.toString()]
                                                      .values
                                                      .first,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                        : Container(
                                          height: 64.0,
                                          color: Colors.white,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 20.0,
                                            ),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Center(
                                                    child: Text(
                                                      'Select prompt and answer',
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: 16,
                                                  height: 16,
                                                  decoration: BoxDecoration(
                                                    color: Colors.transparent,
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                      color:
                                                          ColorConstants
                                                              .iconMainColor,
                                                      width: 1,
                                                    ),
                                                  ),
                                                  child: Icon(
                                                    Icons.add,
                                                    size: 12.0,
                                                    color:
                                                        ColorConstants
                                                            .iconMainColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40.0, top: 10.0),
                  child: MainButton(
                    title: 'Next',
                    onPressedButton: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      context.go(
                        '${Routes.surveyProfile.path}/${Routes.surveyCongratulation.path}',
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
