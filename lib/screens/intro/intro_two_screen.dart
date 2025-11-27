import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/intro_dots.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/style/color_constants.dart';
import 'package:toast/screens/partials/color_text_container.dart';

class IntroTwoScreen extends StatelessWidget {
  const IntroTwoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          MainBackground(),
          Positioned.fill(
            child: Align(
              alignment: Alignment.topCenter,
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
                              clipBehavior: Clip.none,
                              alignment: Alignment.topCenter,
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
                                          'assets/images/intro/intro_image3.png',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  top: 120,
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Container(
                                        width: 327.0,
                                        height: 77.0,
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
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                left: 20,
                                              ),
                                              child: Image.asset(
                                                'assets/images/intro/intro_image7.png',
                                              ),
                                            ),
                                            SizedBox(width: 5.0),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'David just invite you a live call',
                                                  style: TextStyle(
                                                    fontSize: 14.0,
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.5,
                                                    color:
                                                        ColorConstants
                                                            .mainTextColor,
                                                  ),
                                                ),
                                                ColorTextContainer(
                                                  text: '04:30',
                                                  containerColor:
                                                      ColorConstants
                                                          .timeContainerColor,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: -55.0,
                                        right: 50.0,
                                        child: SvgPicture.asset(
                                          'assets/images/intro/intro_image4.svg',
                                        ),
                                      ),
                                    ],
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
                                          'Feel more,',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            height: 1.5,
                                            fontSize: 32.0,
                                            letterSpacing: -0.54,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 8.0),
                                      Text(
                                        'text less',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          height: 1.5,
                                          fontSize: 32.0,
                                          letterSpacing: -0.54,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'During talking, help really understanding each other through body language',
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
                                    child: const IntroDots(currentDotIndex: 1),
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
                        title: 'Next',
                        type: ButtonType.outlineButton,
                        onPressedButton: () {
                          context.go(
                            '${Routes.introOne.path}/${Routes.introTwo.path}/${Routes.introThree.path}',
                          );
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
