import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/helpers/check_numeric_input.dart';
import 'package:toast/helpers/phone_number_space_formater.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/bottom_sheets/list_bottom_sheet.dart';
import 'package:toast/screens/partials/input_text.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/style/color_constants.dart';

class PhoneNumberScreen extends StatefulWidget {
  const PhoneNumberScreen({super.key});

  @override
  State<PhoneNumberScreen> createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends State<PhoneNumberScreen> {
  final _phoneNumberController = TextEditingController();

  String _countryCode = '+84';
  String _phoneNumber = '';
  bool _isCanPressButton = false;
  bool _isCanPhoneValidate = false;

  @override
  void dispose() {
    _phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: InkWell(
        onTap: () {
          if (context.canPop()) {
            context.pop();
          }
        },
        child: const SizedBox(width: 40, height: 40, child: BackIconButton()),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          MainBackground(),
          Padding(
            padding: const EdgeInsets.only(
              top: 120.0,
              left: 24.0,
              right: 24.0,
              bottom: 40.0,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minWidth: constraints.maxWidth,
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          PageTitle(
                            title: 'What’s your number ?',
                            description:
                                'We never share this with anyone and it won’t be on your profile.',
                          ),
                          SizedBox(height: 100.0),
                          InputText(
                            keyboardType: TextInputType.phone,
                            textEditingController: _phoneNumberController,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              PhoneNumberSpaceFormater(),
                            ],
                            hintText: '  Your number phone',
                            prefix: InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  builder: (BuildContext context) {
                                    return ListBottomSheet(
                                      title: 'Country',
                                      isShowBottomContainer: true,
                                      isShowSearchBar: true,
                                      bottomSheetList:
                                          UserCountry.values.toList(),
                                          onResult: (countryCode) {
                                              // print('countryCode: ${countryCode}');
                                            if(countryCode.isNotEmpty){
                                              setState(() {
                                                _countryCode = countryCode.first.value;
                                              });
                                              if(context.canPop()){
                                                context.pop();
                                              }
                                            }
                                          },
                                    );
                                  },
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    _countryCode,
                                    style: TextStyle(
                                      fontSize: 18.0,
                                      fontWeight: FontWeight.w600,
                                      color: ColorConstants.mainTextColor,
                                    ),
                                  ),
                                  SizedBox(width: 10.0),
                                  Icon(Icons.keyboard_arrow_down),
                                  SizedBox(width: 10.0),
                                ],
                              ),
                            ),
                            onChanged: (phoneNumber) {
                              if (phoneNumber.toString().trim() != '') {
                                setState(() {
                                  _isCanPressButton = true;
                                });
                              } else {
                                setState(() {
                                  _isCanPressButton = false;
                                  _isCanPhoneValidate = false;
                                });
                              }
                              _phoneNumber = phoneNumber;
                            },
                            errorText:
                                _isCanPhoneValidate
                                    ? '*Invalid phone number. Please try again!'
                                    : null,
                          ),
                          Expanded(child: Container()),
                          MainButton(
                            title: 'Continue',
                            type:
                                _isCanPressButton
                                    ? ButtonType.enabledButton
                                    : ButtonType.disableButton,
                            onPressedButton:
                                _isCanPressButton
                                    ? () {
                                      if (!CheckNumericInput.isNumeric(
                                        _phoneNumber,
                                      )) {
                                        // Action
                                        setState(() {
                                          _isCanPhoneValidate = true;
                                        });
                                        context.go(
                                          '${Routes.signup.path}/${Routes.phoneNumber.path}/${Routes.opt.path}',
                                        );
                                      }
                                    }
                                    : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
