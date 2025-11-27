import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/screens/partials/color_text_container.dart';
import 'package:toast/screens/partials/heart_badge.dart';
import 'package:toast/style/color_constants.dart';

import '../../constants/enums.dart';
import '../../models/radio_button_model.dart';
import '../partials/bottom_action_sheet.dart';
import '../partials/bottom_sheets/block_bottom_sheet.dart';
import '../partials/snackbar/custom_snackbar.dart';
import '../partials/snackbar/top_snack_bar.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  bool _isLike = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: ColorConstants.backgroundSurfaceColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                if (context.canPop()) {
                  context.pop();
                }
              },
              child: Container(
                width: 40.0,
                height: 40.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/close_icon.svg',
                    width: 14.0,
                    height: 14.0,
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                showCustomActionSheet(
                  context: context,
                  onReport: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (BuildContext context) {
                        return BlockBottomSheet(
                          title: 'Report',
                          isAttachFile: true,
                          bottomSheetList: [
                            RadioButtonModel('Fake account'),
                            RadioButtonModel('Scammers'),
                          ],
                          onResult: (other) {
                            showTopSnackBar(
                              snackBarPosition: SnackBarPosition.top,
                              Overlay.of(context),
                              CustomSnackbar(
                                backgroundColor:
                                    ColorConstants.backgroundDarKColor,
                                contentWidget: Text(
                                  'You have reported a person.',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              dismissType: SnackBarDismissType.onSwipe,
                            );
                          },
                        );
                      },
                    );
                  },
                  onBlock: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (BuildContext context) {
                        return BlockBottomSheet(
                          title: 'Block',
                          bottomSheetList: [
                            RadioButtonModel('This person is so hateful'),
                            RadioButtonModel('Harassing behavior'),
                            RadioButtonModel('Talk impolitely'),
                          ],
                          onResult: (other) {
                            showTopSnackBar(
                              snackBarPosition: SnackBarPosition.top,
                              Overlay.of(context),
                              CustomSnackbar(
                                backgroundColor:
                                    ColorConstants.backgroundDarKColor,
                                contentWidget: Text(
                                  'You have blocked a person.',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              dismissType: SnackBarDismissType.onSwipe,
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
              child: Container(
                width: 40.0,
                height: 40.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/vertical_dots_icon.svg',
                    width: 14.0,
                    height: 14.0,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.fitWidth,
              child: Image.asset('assets/images/temp/profile0.jpeg'),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 30.0, 20.0, 20.0),
              child: Column(
                children: [
                  Row(
                    spacing: 20.0,
                    children: [
                      SvgPicture.asset(
                        'assets/images/blue_medal.svg',
                        width: 16.0,
                      ),
                      SvgPicture.asset('assets/images/crown.svg', width: 16.0),
                      HeartBadge(
                        title: 'Like you',
                        iconPath: 'assets/images/heart_like.svg',
                        fillColor: ColorConstants.backgroundRedColor,
                        fontColor: ColorConstants.backgroundNotiRedColor,
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0, bottom: 30.0),
                    child: Row(
                      children: [
                        Text(
                          'Albert Flores, 34',
                          style: TextStyle(
                            fontSize: 24.0,
                            fontWeight: FontWeight.w600,
                            color: ColorConstants.iconMainColor,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    spacing: 8.0,
                    children: [
                      SvgPicture.asset('assets/images/profile/cup_icon.svg'),
                      Text(
                        'About',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.iconMainColor,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 25.0),
                    child: Text(
                      'Hi, I’m Alexa,. I am 19 and want to find someone and have a bit of fun with. I enjoy music, meeting friends, video game and sport. Nice to see you!',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.iconMainColor,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Row(
                    spacing: 8.0,
                    children: [
                      SvgPicture.asset(
                        'assets/images/profile/location_icon.svg',
                      ),
                      Text(
                        'Living in',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.iconMainColor,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 20.0),
                    child: Row(
                      children: [
                        Text(
                          'New York, USA',
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w500,
                            color: ColorConstants.iconMainColor,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            FittedBox(
              fit: BoxFit.fitWidth,
              child: Image.asset('assets/images/temp/profile1.jpeg'),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 8.0,
                    children: [
                      SvgPicture.asset('assets/images/profile/gender_icon.svg'),
                      Text(
                        'I’m',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.iconMainColor,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 25.0),
                    child: Text(
                      'Straight man',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.iconMainColor,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Row(
                    spacing: 8.0,
                    children: [
                      SvgPicture.asset('assets/images/profile/look_icon.svg'),
                      Text(
                        'I’m looking for',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.iconMainColor,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 20.0),
                    child: Wrap(
                      spacing: 8.0,
                      runSpacing: 4.0,
                      children: [
                        ColorTextContainer(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                          text: 'Casual dating',
                          containerColor: Colors.white,
                        ),
                        ColorTextContainer(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                          text: 'Long-term relationship',
                          containerColor: Colors.white,
                        ),
                      ],
                    ),
                  ),
                  Row(
                    spacing: 8.0,
                    children: [
                      SvgPicture.asset(
                        'assets/images/profile/pallete_icon.svg',
                      ),
                      Text(
                        'Passions',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.iconMainColor,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 25.0),
                    child: Text(
                      'Traveling, pets, sports, coffee, music, books.',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.iconMainColor,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            FittedBox(
              fit: BoxFit.fitWidth,
              child: Image.asset('assets/images/temp/profile2.jpeg'),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 8.0,
                    children: [
                      SvgPicture.asset(
                        'assets/images/profile/education_icon.svg',
                      ),
                      Text(
                        'Education',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.iconMainColor,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 25.0),
                    child: Text(
                      'Graduate degree',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.iconMainColor,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Row(
                    spacing: 8.0,
                    children: [
                      SvgPicture.asset('assets/images/profile/job_icon.svg'),
                      Text(
                        'I am',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.iconMainColor,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 25.0),
                    child: Text(
                      'Product manager',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.iconMainColor,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Row(
                    spacing: 8.0,
                    children: [
                      SvgPicture.asset('assets/images/profile/height_icon.svg'),
                      Text(
                        'My height is',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.iconMainColor,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 25.0),
                    child: Text(
                      '5”8 (185 cm)',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.iconMainColor,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            FittedBox(
              fit: BoxFit.fitWidth,
              child: Image.asset('assets/images/temp/profile3.jpeg'),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 8.0,
                    children: [
                      SvgPicture.asset('assets/images/profile/prompt_icon.svg'),
                      Text(
                        'Prompts',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.iconMainColor,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 10.0),
                    child: Text(
                      '1. Who you will be in 5 years later?',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                        color: ColorConstants.iconMainColor,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Text(
                    'I want to become a business successfull men.',
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color: ColorConstants.iconMainColor,
                      height: 1.5,
                    ),
                  ),
                  DottedBorder(
                    color: ColorConstants.borderButtonColor,
                    dashPattern: [2, 2],
                    customPath: (_) {
                      return Path()
                        ..moveTo(0, 20)
                        ..lineTo(250, 20);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
                      child: Container(),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 10.0),
                    child: Text(
                      '2. Who you will be in 5 years later?',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                        color: ColorConstants.iconMainColor,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Text(
                    'I want to become a business successfull men.',
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color: ColorConstants.iconMainColor,
                      height: 1.5,
                    ),
                  ),
                  DottedBorder(
                    color: ColorConstants.borderButtonColor,
                    dashPattern: [2, 2],
                    customPath: (_) {
                      return Path()
                        ..moveTo(0, 20)
                        ..lineTo(250, 20);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
                      child: Container(),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0, bottom: 10.0),
                    child: Text(
                      '3. Who you will be in 5 years later?',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                        color: ColorConstants.iconMainColor,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Text(
                    'I want to become a business successfull men.',
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color: ColorConstants.iconMainColor,
                      height: 1.5,
                    ),
                  ),
                  DottedBorder(
                    color: ColorConstants.borderButtonColor,
                    dashPattern: [2, 2],
                    customPath: (_) {
                      return Path()
                        ..moveTo(0, 20)
                        ..lineTo(250, 20);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
                      child: Container(),
                    ),
                  ),
                ],
              ),
            ),
            FittedBox(
              fit: BoxFit.fitWidth,
              child: Image.asset('assets/images/temp/profile4.jpeg'),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    if (_isLike) {
                      _isLike = false;
                    } else {
                      _isLike = true;
                      showTopSnackBar(
                        snackBarPosition: SnackBarPosition.top,
                        Overlay.of(context),
                        CustomSnackbar(
                          contentWidget: Text(
                            '😍 😍 😍 You just expressed your love for person',
                            style: TextStyle(
                              color: ColorConstants.iconMainColor,
                              fontSize: 14.0,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        dismissType: SnackBarDismissType.onSwipe,
                      );
                    }
                  });
                },
                child: SizedBox(
                  width: 46.0,
                  height: 46.0,
                  child: SvgPicture.asset(
                    _isLike
                        ? 'assets/images/heart_active.svg'
                        : 'assets/images/heart_disactive.svg',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
