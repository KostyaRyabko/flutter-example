import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/animations/onboard_animation.dart';
import 'package:toast/screens/partials/intro_dots.dart';
import 'package:toast/screens/partials/main_button.dart';

class HomeOnboard extends StatefulWidget {
  const HomeOnboard({super.key});

  @override
  State<HomeOnboard> createState() => _HomeOnboardState();
}

class _HomeOnboardState extends State<HomeOnboard>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  int maxSteps = 3;

  @override
  void initState() {
    tabController = TabController(length: maxSteps, vsync: this);
    tabController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  Future<void> _setShowOnboard() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('show_home_onboard', false);
  }

  Widget _onboardStep(
    int index,
    Widget content,
    String backgroundPath,
    String buttonTitle,
    ButtonType buttonType,
    double buttonWidth,
  ) {
    return Stack(
      children: [
        Image.asset(
          backgroundPath,
          fit: BoxFit.cover,
          height: double.infinity,
          width: double.infinity,
          alignment: Alignment.center,
        ),
        Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            children: [
              Flexible(flex: 12, child: Center(child: content)),
              Column(
                children: [
                  IntroDots(currentDotIndex: index, totalDotCount: maxSteps),
                  SizedBox(height: 16.0),
                  MainButton(
                    title: buttonTitle,
                    height: 40.0,
                    width: buttonWidth,
                    type: buttonType,
                    buttonFontSize: 14.0,
                    buttonFontWeight: FontWeight.w600,
                    onPressedButton: () {
                      if (buttonType == ButtonType.enabledButton) {
                        _setShowOnboard();
                        context.pushReplacement(Routes.home.path);
                      } else {
                        tabController.animateTo(index + 1);
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TabBarView(
        controller: tabController,
        children: [
          _onboardStep(
            tabController.index,
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 30.0, right: 150.0),
                  child: SizedBox(
                    width: 200.0,
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        Image.asset(
                          'assets/images/onboard/onboard_image6.png',
                          width: 100.0,
                          height: 100.0,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: 150.0,
                            left: 25.0,
                          ),
                          child: OnboardAnimation(
                            start: Alignment.centerRight,
                            end: Alignment.centerLeft,
                            angle: 150.0,
                            reverse: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            'assets/images/onboard/onboard_background1.png',
            'Next',
            ButtonType.greyButton,
            64.0,
          ),
          _onboardStep(
            tabController.index,
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 30.0, left: 150.0),
                  child: SizedBox(
                    width: 160.0,
                    height: 300.0,
                    child: Stack(
                      alignment: Alignment.topRight,
                      children: [
                        Image.asset(
                          'assets/images/onboard/onboard_image7.png',
                          width: 100.0,
                          height: 100.0,
                        ),
                        OnboardAnimation(
                          start: Alignment.bottomCenter,
                          end: Alignment.center,
                          angle: 330,
                          duration: 5,
                          curve: Curves.easeOutCirc,
                        ),
                      ],
                    ),
                  ),
                ),
                // SizedBox(height: 50.0),
                const Text(
                  'List of people who have liked you',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            'assets/images/onboard/onboard_background1.png',
            'Next',
            ButtonType.greyButton,
            64.0,
          ),
          _onboardStep(
            tabController.index,
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 474.0,
                  padding: const EdgeInsets.only(bottom: 0.0, top: 0.0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/images/onboard/onboard_image8.png',
                        width: 382.0,
                        height: 474.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 30, top: 120),
                        child: OnboardAnimation(
                          start: Alignment.bottomRight,
                          end: Alignment.bottomLeft,
                          angle: 30.0,
                          duration: 2,
                          reverse: true,
                        ),
                      ),
                    ],
                  ),
                ),
                const Text(
                  "Swipe left to view a person's profile",
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            'assets/images/onboard/onboard_background1.png',
            'Got it',
            ButtonType.enabledButton,
            64.0,
          ),
        ],
      ),
    );
  }
}
