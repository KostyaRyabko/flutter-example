import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/color_text_container.dart';
import 'package:toast/style/color_constants.dart';

class OptScreen extends StatefulWidget {
  const OptScreen({super.key});

  @override
  State<OptScreen> createState() => _OptScreenState();
}

class _OptScreenState extends State<OptScreen> {
  late final TextEditingController pinController;
  late final FocusNode focusNode;
  late final GlobalKey<FormState> formKey;
  static const int otpCodeLength = 6;
  bool _isCanPressButton = false;
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    formKey = GlobalKey<FormState>();
    pinController = TextEditingController();
    focusNode = FocusNode();
  }

  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  final defaultPinTheme = PinTheme(
    width: 46,
    height: 56,
    textStyle: const TextStyle(
      fontSize: 18,
      color: ColorConstants.mainTextColor,
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: ColorConstants.inputTextEnableColor),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          MainBackground(),
          Column(
            children: [
              Flexible(
                fit: FlexFit.tight,
                flex: 10,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 120.0,
                      left: 24.0,
                      right: 24.0,
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Verify your number',
                          style: TextStyle(
                            fontSize: 24.0,
                            fontWeight: FontWeight.w600,
                            color: ColorConstants.mainTextColor,
                          ),
                        ),
                        Text(
                          'Enter the 6-digit code sent to +84 96****4321',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.w700,
                            color: ColorConstants.mainTextColor,
                          ),
                        ),
                        SizedBox(height: 70.0),
                        Form(
                          key: formKey,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: Pinput(
                                  length: otpCodeLength,
                                  // smsRetriever: smsRetriever,
                                  controller: pinController,
                                  focusNode: focusNode,
                                  preFilledWidget: Text('_'),
                                  defaultPinTheme: defaultPinTheme,
                                  separatorBuilder:
                                      (index) => const SizedBox(width: 8),
                                  validator: (value) {
                                    return null;
                                    // return value == '222222'
                                    //     ? null
                                    //     : 'Pin is incorrect';
                                  },
                                  hapticFeedbackType:
                                      HapticFeedbackType.lightImpact,
                                  onCompleted: (pin) {
                                    if (pin.length == otpCodeLength) {
                                      setState(() {
                                        _isCanPressButton = true;
                                      });
                                      if (pin == '222222') {
                                        setState(() {
                                          _isValid = true;
                                        });
                                      }
                                      debugPrint('onCompleted: $pin');
                                    }
                                  },
                                  onChanged: (value) {
                                    debugPrint('onChanged: $value');
                                  },

                                  cursor: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.only(
                                          bottom: 9,
                                        ),
                                        width: 22,
                                        height: 1,
                                        color: Colors.amber,
                                      ),
                                    ],
                                  ),
                                  focusedPinTheme: defaultPinTheme.copyWith(
                                    decoration: defaultPinTheme.decoration!
                                        .copyWith(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color:
                                                ColorConstants
                                                    .inputTextFocusColor,
                                          ),
                                        ),
                                  ),
                                  submittedPinTheme: defaultPinTheme.copyWith(
                                    decoration: defaultPinTheme.decoration!
                                        .copyWith(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color:
                                                ColorConstants
                                                    .iconSeconddaryColor,
                                          ),
                                        ),
                                  ),
                                  errorPinTheme: defaultPinTheme.copyBorderWith(
                                    border: Border.all(color: Colors.redAccent),
                                  ),
                                ),
                              ),
                              _isValid
                                  ? Padding(
                                    padding: const EdgeInsets.only(
                                      top: 4.0,
                                      left: 8.0,
                                    ),
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(
                                          'assets/images/sign_up/sign_up_error.svg',
                                        ),
                                        SizedBox(width: 6.0),
                                        Text(
                                          'Code wrong. Please try again!',
                                          style: TextStyle(
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w400,
                                            color:
                                                ColorConstants
                                                    .backgroundNotiRedColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                  : Container(),
                              SizedBox(height: 50.0),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('Code sent. Reend in  '),
                                  ColorTextContainer(
                                    text: '23:59:50',
                                    containerColor:
                                        ColorConstants.backgroundInfoBlueColor,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 40.0, top: 10.0),
                child: MainButton(
                  title: 'Verify',
                  type:
                      _isCanPressButton
                          ? ButtonType.enabledButton
                          : ButtonType.disableButton,
                
                  onPressedButton:
                      _isCanPressButton
                          ? () {
                            focusNode.unfocus();
                            formKey.currentState!.validate();
                            context.go(Routes.surveyRegister.path);
                          }
                          : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
