import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:toast/models/radio_button_model.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/icon_radio_buttons.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';
import 'package:toast/style/color_constants.dart';

class ExcitesSurveyScreen extends StatefulWidget {
  final TabController tabController;
  const ExcitesSurveyScreen({super.key, required this.tabController});

  @override
  State<ExcitesSurveyScreen> createState() => _ExcitesSurveyScreenState();
}

class _ExcitesSurveyScreenState extends State<ExcitesSurveyScreen> {
  final List<RadioButtonModel> items = [
    RadioButtonModel(
      'Food',
      iconWidget: SvgPicture.asset('assets/images/survey/hobbies_food.svg'),
    ),
    RadioButtonModel(
      'Travel',
      iconWidget: SvgPicture.asset('assets/images/survey/hobbies_travel.svg'),
    ),
    RadioButtonModel(
      'Fashion',
      iconWidget: SvgPicture.asset('assets/images/survey/hobbies_fashion.svg'),
    ),
    RadioButtonModel(
      'Music',
      iconWidget: SvgPicture.asset('assets/images/survey/hobbies_music.svg'),
    ),
    RadioButtonModel(
      'Pets',
      iconWidget: SvgPicture.asset('assets/images/survey/hobbies_pets.svg'),
    ),
    RadioButtonModel(
      'Art',
      iconWidget: SvgPicture.asset('assets/images/survey/hobbies_art.svg'),
    ),
    RadioButtonModel(
      'Coffee',
      iconWidget: SvgPicture.asset('assets/images/survey/hobbies_coffee.svg'),
    ),
    RadioButtonModel(
      'Footboll',
      iconWidget: SvgPicture.asset(
        'assets/images/survey/hobbies_football.svg',
      ),
    ),
    RadioButtonModel(
      'Books',
      iconWidget: SvgPicture.asset('assets/images/survey/hobbies_book.svg'),
    ),
    RadioButtonModel(
      'Movies',
      iconWidget: SvgPicture.asset('assets/images/survey/hobbies_movie.svg'),
    ),
    RadioButtonModel(
      'Games',
      iconWidget: SvgPicture.asset('assets/images/survey/hobbies_game.svg'),
    ),
    RadioButtonModel(
      'Texhnology',
      iconWidget: SvgPicture.asset(
        'assets/images/survey/hobbies_technology.svg',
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
                  title: 'Upload your images',
                  description:
                      'Show your hobbies, vibes to epress yourself better',
                ),
                IconRadioButtons(items: items, 
                isMultiSelect: true,
                onResult: (items) {}),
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
