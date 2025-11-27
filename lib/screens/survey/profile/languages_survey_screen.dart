import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/bottom_sheets/list_bottom_sheet.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/style/color_constants.dart';

class LanguagesSurveyScreen extends StatefulWidget {
  final TabController tabController;
  const LanguagesSurveyScreen({super.key, required this.tabController});

  @override
  State<LanguagesSurveyScreen> createState() => _LanguagesSurveyScreenState();
}

class _LanguagesSurveyScreenState extends State<LanguagesSurveyScreen> {
  List<dynamic> _selectedLanguages = [];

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
                  title: 'Languages you can talk',
                  description: 'You can add more than one',
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 40.0),
                  child: Column(
                    children:
                        _selectedLanguages
                            .map<Widget>(
                              (lang) => Padding(
                                padding: const EdgeInsets.only(bottom: 20.0),
                                child: Container(
                                  height: 56.0,
                               
                                  decoration: BoxDecoration(
                                       color: Colors.white,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16.0),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20.0,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Center(
                                            child: Text(lang.title),
                                          ),
                                        ),
                                        Container(
                                          width: 16,
                                          height: 16,
                                          decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: ColorConstants.backgroundNotiRedColor,
                                              width: 1,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.remove,
                                            size: 12.0,
                                            color: ColorConstants.backgroundNotiRedColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),
                DottedBorder(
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
                              title: 'Languages',
                              isShowBottomContainer: true,
                              isShowSearchBar: true,
                              isMultiSelect: true,
                              bottomSheetList: Languages.values.toList(),
                              onResult: (languages) {
                                if (languages.isNotEmpty) {
                                  setState(() {
                                    _selectedLanguages = languages;
                                  });
                                }
                                print('LANGUAGES: ${languages}');
                                if (context.canPop()) {
                                  context.pop();
                                }
                              },
                            );
                          },
                        );
                      },
                      child: Container(
                        height: 64.0,
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: Center(child: Text('Select language')),
                              ),
                              Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: ColorConstants.iconMainColor,
                                    width: 1,
                                  ),
                                ),
                                child: Icon(
                                  Icons.add,
                                  size: 12.0,
                                  color: ColorConstants.iconMainColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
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
