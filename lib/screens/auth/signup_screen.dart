import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/signup_button.dart';
import 'package:toast/style/color_constants.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          MainBackground(),
          Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: Column(
              children: [
                Flexible(
                  fit: FlexFit.tight,
                  flex: 10,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 44.0,
                            bottom: 20.0,
                          ),
                          child: Image.asset(
                            'assets/images/sign_up/sign_up_bread.png',
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/sign_up/sign_up_logo.png',
                            ),
                            Image.asset(
                              'assets/images/sign_up/sign_up_text.png',
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 20.0),
                          child: Text(
                            'It\'s time to join the live dating app',
                            style: TextStyle(
                              color: ColorConstants.signupTextColor,
                              fontSize: 18.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 24.0,
                            right: 24.0,
                            top: 20.0,
                          ),
                          child: Column(
                            children: [
                              SignupButton(
                                title: 'Continue with Apple',
                                imagePath:
                                    'assets/images/sign_up/sign_up_apple.svg',
                                onPressedButton: () {},
                              ),
                              SizedBox(height: 20.0),
                              SignupButton(
                                title: 'Continue with Facebook',
                                imagePath:
                                    'assets/images/sign_up/sign_up_facebook.svg',
                                onPressedButton: () {},
                              ),
                              SizedBox(height: 20.0),
                              SignupButton(
                                title: 'Continue with Google',
                                imagePath:
                                    'assets/images/sign_up/sign_up_google.svg',
                                onPressedButton: () {},
                              ),
                              SizedBox(height: 20.0),
                              SignupButton(
                                title: 'Use cell phone number',
                                imagePath:
                                    'assets/images/sign_up/sign_up_call.svg',
                                onPressedButton: () {
                                  context.go(
                                    '${Routes.signup.path}/${Routes.phoneNumber.path}',
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'By signing up, you agree to our ',
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.secondaryTextColor,
                      ),
                    ),
                    Text(
                      'Terms.',
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w700,
                        color: ColorConstants.iconInfoColor,
                      ),
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'See how we use your data in our  ',
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.secondaryTextColor,
                      ),
                    ),
                    Text(
                      'Privacy Policy.',
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w700,
                        color: ColorConstants.iconInfoColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
