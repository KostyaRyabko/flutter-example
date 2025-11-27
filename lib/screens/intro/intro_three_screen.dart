import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/intro_dots.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/style/color_constants.dart';

class IntroThreeScreen extends StatelessWidget {
  const IntroThreeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          MainBackground(),
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(34.0, 60.0, 34.0, 40.0),
                child: Column(
                  children: [
                    Flexible(
                      fit: FlexFit.tight,
                      flex: 10,
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.topCenter,
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(32.0),
                                      topRight: Radius.circular(32.0),
                                    ),
                                    border: Border(
                                      top: BorderSide(
                                        width: 8.0,
                                        color: ColorConstants.imageBorderColor,
                                      ),
                                      left: BorderSide(
                                        width: 8.0,
                                        color: ColorConstants.imageBorderColor,
                                      ),
                                      right: BorderSide(
                                        width: 8.0,
                                        color: ColorConstants.imageBorderColor,
                                      ),
                                    ),
                                  ),

                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(24.0),
                                          topRight: Radius.circular(24.0),
                                        ),
                                        child: Image.asset(
                                          'assets/images/intro/intro_image5.png',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  top: -20,
                                  child: Container(
                                    width: 138.34,
                                    height: 50.0,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(
                                        26.71,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black,
                                          spreadRadius: -8,
                                          blurRadius: 5,
                                          offset: Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/images/blue_medal.svg',
                                        ),
                                        Text(
                                          'Verifed',
                                          style: TextStyle(
                                            fontSize: 17.0,
                                            fontWeight: FontWeight.w600,
                                            color: ColorConstants.mainTextColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                Positioned.fill(
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors:
                                              ColorConstants.imageLinerGradient,
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          tileMode: TileMode.clamp,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              width: double.infinity,
                              child: Column(
                                children: [
                                  Wrap(
                                    alignment: WrapAlignment.center,
                                    children: [
                                      Text(
                                        'Live dating is',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          height: 1.5,
                                          fontSize: 32.0,
                                          letterSpacing: -0.54,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(width: 8.0),
                                      ShaderMask(
                                        blendMode: BlendMode.srcIn,
                                        shaderCallback:
                                            (bounds) => LinearGradient(
                                              colors:
                                                  ColorConstants
                                                      .iconBrandLinerGradient,
                                            ).createShader(
                                              Rect.fromLTWH(
                                                0,
                                                0,
                                                bounds.width,
                                                bounds.height,
                                              ),
                                            ),
                                        child: Text(
                                          'Real',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            height: 1.5,
                                            fontSize: 32.0,
                                            letterSpacing: -0.54,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'Minimize ghosting, spam, unknown how to do next ... by see in real people face to face',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: ColorConstants.mainTextColor,
                                      height: 1.5,
                                      fontSize: 16.0,
                                      letterSpacing: 0,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 20.0),
                                    child: const IntroDots(currentDotIndex: 2),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: MainButton(
                        title: 'Let\'s get started',
                        type: ButtonType.enabledButton,
                        onPressedButton: () {
                          context.pushReplacement(Routes.signup.path);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
