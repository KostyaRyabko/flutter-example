import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/dialogs/profile_complete_dialog.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/style/color_constants.dart';

class VerifySurveyScreen extends StatefulWidget {
  const VerifySurveyScreen({super.key});

  @override
  State<VerifySurveyScreen> createState() => _VerifySurveyScreenState();
}

class _VerifySurveyScreenState extends State<VerifySurveyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          MainBackground(),
          Padding(
            padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 60.0),
            child: Column(
              children: [
                Flexible(
                  fit: FlexFit.tight,
                  flex: 10,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Image.asset('assets/images/survey/survey_verify.png'),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 30.0,
                            bottom: 40.0,
                          ),
                          child: PageTitle(
                            title: 'Verify your account',
                            description:
                                'Toast is space where real people can find each other, so let verify your account see real people.',
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.0),
                            color: Colors.white,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      'assets/images/circle.svg',
                                      width: 16.0,
                                      height: 16.0,
                                    ),
                                    Flexible(
                                      child: Text(
                                        '  Only 1 step to verify',
                                        overflow: TextOverflow.ellipsis,
                                        softWrap: false,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: ColorConstants.mainTextColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 20.0,
                                  ),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/images/camera.svg',
                                        width: 16.0,
                                        height: 16.0,
                                      ),
                                      Flexible(
                                        child: Text(
                                          '  Selfie with real face',
                                          overflow: TextOverflow.ellipsis,
                                          softWrap: false,
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: ColorConstants.mainTextColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      'assets/images/eye.svg',
                                      width: 16.0,
                                    ),
                                    Flexible(
                                      child: Text(
                                        '  Verify photo will not show on profile',
                                        overflow: TextOverflow.ellipsis,
                                        softWrap: false,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: ColorConstants.mainTextColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 20.0),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/images/blue_medal.svg',
                                        width: 16.0,
                                        height: 16.0,
                                      ),
                                      Flexible(
                                        child: Text(
                                          '  Only 1 step to verify',
                                          overflow: TextOverflow.ellipsis,
                                          softWrap: false,
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: ColorConstants.mainTextColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: MainButton(
                    title: 'Next',
                    onPressedButton: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return ProfileCompleteDialog();
                        },
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40.0, top: 20.0),
                  child: MainButton(
                    title: 'Skip',
                    type: ButtonType.outlineButton,
                    onPressedButton: () {},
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
