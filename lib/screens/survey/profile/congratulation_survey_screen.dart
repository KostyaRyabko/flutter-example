import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/style/color_constants.dart';

class CongratulationSurveyScreen extends StatefulWidget {
  const CongratulationSurveyScreen({super.key});

  @override
  State<CongratulationSurveyScreen> createState() =>
      _CongratulationSurveyScreenState();
}

class _CongratulationSurveyScreenState
    extends State<CongratulationSurveyScreen> {

  Future<void> _setShowOnboard() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('show_home_onboard', true);
    prefs.setBool('show_new_user_onboard', true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          MainBackground(),
          Padding(
            padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 40.0),
            child: Column(
              children: [
                Image.asset('assets/images/survey/survey_congratulation.png'),
                Padding(
                  padding: const EdgeInsets.only(top: 40.0),
                  child: ShaderMask(
                    blendMode: BlendMode.srcIn,
                    shaderCallback:
                        (bounds) => LinearGradient(
                          colors: ColorConstants.iconBrandLinerGradient,
                        ).createShader(
                          Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                        ),
                    child: Text(
                      'Congratulation!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        height: 1.5,
                        fontSize: 32.0,
                        letterSpacing: -0.54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Text(
                  'That is everything.',
                  style: TextStyle(
                    color: ColorConstants.secondaryTextColor,
                    fontSize: 12.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'You have completed your profile.',
                  style: TextStyle(
                    color: ColorConstants.secondaryTextColor,
                    fontSize: 12.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40.0, top: 10.0),
                  child: MainButton(
                    title: 'Done',
                    type: ButtonType.enabledButton,
                    onPressedButton: () {
                      _setShowOnboard();
                      context.pushReplacement(Routes.home.path);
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
