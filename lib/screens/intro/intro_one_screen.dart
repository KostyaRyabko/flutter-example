import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/mixins/app_locale.dart';
import 'package:toast/screens/partials/intro_dots.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/color_text_container.dart';
import 'package:toast/style/color_constants.dart';
import 'package:flutter_localization/flutter_localization.dart';

class IntroOneScreen extends StatefulWidget {
  const IntroOneScreen({super.key});

  @override
  State<IntroOneScreen> createState() => _IntroOneScreenState();
}

class _IntroOneScreenState extends State<IntroOneScreen> {
  final FlutterLocalization localization = FlutterLocalization.instance;

  void _changeLanguage(String langCode) {
    localization.translate(langCode);
  }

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
                                      Image.asset(
                                        'assets/images/intro/intro_image1.png',
                                      ),
                                      Positioned.fill(
                                        child: Align(
                                          alignment: Alignment.topLeft,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              left: 13.0,
                                              top: 13.0,
                                            ),
                                            child: const ColorTextContainer(
                                              text: '04:55',
                                              textColor: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned.fill(
                                        child: Align(
                                          alignment: Alignment.topRight,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              right: 13.0,
                                              top: 13.0,
                                            ),
                                            child: Image.asset(
                                              'assets/images/intro/intro_image2.png',
                                            ),
                                          ),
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
                                      Text(
                                        AppLocale.fiveMin.getString(context),
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          height: 1.5,
                                          fontSize: 32.0,
                                          letterSpacing: -0.54,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(width: 8.0),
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
                                          AppLocale.videoCall.getString(
                                            context,
                                          ),
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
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
                                    AppLocale.description.getString(context),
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
                                    child: const IntroDots(),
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
                        title: AppLocale.next.getString(context),
                        type: ButtonType.outlineButton,
                        onPressedButton: () {
                          context.go(
                            '${Routes.introOne.path}/${Routes.introTwo.path}',
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 50,
            right: 30,
            child: PopupMenuButton<String>(
              onSelected: _changeLanguage,
              itemBuilder: (BuildContext context) {
                return [
                  PopupMenuItem<String>(value: 'en', child: Text('English')),
                  PopupMenuItem<String>(value: 'de', child: Text('Deutsch')),
                  PopupMenuItem<String>(value: 'es', child: Text('Español')),
                ];
              },
              child: Text(
                localization.currentLocale.localeIdentifier.toUpperCase(),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
