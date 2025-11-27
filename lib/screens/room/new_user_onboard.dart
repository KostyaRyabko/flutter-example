import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/animations/onboard_animation.dart';
import 'package:toast/screens/partials/intro_dots.dart';
import 'package:toast/screens/partials/main_button.dart';

class NewUserOnboard extends StatefulWidget {
  const NewUserOnboard({super.key});

  @override
  State<NewUserOnboard> createState() => _NewUserOnboardState();
}

class _NewUserOnboardState extends State<NewUserOnboard>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  int maxSteps = 5;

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
    prefs.setBool('show_new_user_onboard', false);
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
                const Text(
                  'To connect with people in the Online room, switch this button to Join state.',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 50.0, top: 100.0),
                  child: SizedBox(
                    width: 160.0,
                    child: Stack(
                      alignment: Alignment.bottomLeft,
                      children: [
                        Image.asset('assets/images/onboard/onboard_image1.png'),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 30.0),
                          child: OnboardAnimation(
                            start: Alignment.bottomLeft,
                            end: Alignment.bottomRight,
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
            'assets/images/onboard/onboard_background.png',
            'Next',
            ButtonType.greyButton,
            64.0,
          ),
          _onboardStep(
            tabController.index,
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 160.0,
                  height: 350.0,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Image.asset('assets/images/onboard/onboard_image2.png'),
                      OnboardAnimation(
                        start: Alignment.bottomCenter,
                        end: Alignment.center,
                        angle: 15,
                        duration: 5,
                        curve: Curves.easeOutCirc,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 50.0),
                const Text(
                  'Click on the card of the person you want to connect with now.',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            'assets/images/onboard/onboard_background.png',
            'Next',
            ButtonType.greyButton,
            64.0,
          ),
          _onboardStep(
            tabController.index,
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'Click the button to send invitation video call to a person.',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 50.0, top: 10.0),
                  child: SizedBox(
                    width: 250.0,
                    height: 250.0,
                    child: Stack(
                      alignment: Alignment.bottomLeft,
                      children: [
                        Image.asset('assets/images/onboard/onboard_image3.png'),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 30.0),
                          child: OnboardAnimation(
                            start: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            angle: 180,
                            duration: 5,
                            curve: Curves.easeOutCirc,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            'assets/images/onboard/onboard_background.png',
            'Next',
            ButtonType.greyButton,
            64.0,
          ),
          _onboardStep(
            tabController.index,
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 10.0, top: 50.0),
                  child: SizedBox(
                    width: 250.0,
                    height: 220.0,
                    child: Stack(
                      alignment: Alignment.topRight,
                      children: [
                        Image.asset('assets/images/onboard/onboard_image4.png'),
                        OnboardAnimation(
                          start: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          angle: -25,
                          curve: Curves.easeOutCirc,
                          duration: 5,
                        ),
                      ],
                    ),
                  ),
                ),
                const Text(
                  'You can see the list of invitations sent to you here',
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
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'Switch this button to Unjoin state to stop connect with people in Online room.',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 50.0, top: 100.0),
                  child: SizedBox(
                    width: 160.0,
                    child: Stack(
                      alignment: Alignment.bottomLeft,
                      children: [
                        Image.asset('assets/images/onboard/onboard_image5.png'),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 30.0),
                          child: OnboardAnimation(
                            start: Alignment.bottomLeft,
                            end: Alignment.bottomRight,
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
            'assets/images/onboard/onboard_background.png',
            'Got it',
            ButtonType.enabledButton,
            64.0,
          ),
        ],
      ),
    );
  }
}
