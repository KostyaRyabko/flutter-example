import 'package:flutter/material.dart';
import 'package:toast/screens/partials/bottom_sheets/profile_bottom_sheet.dart';
import 'package:toast/screens/partials/color_text_container.dart';
import 'package:toast/screens/partials/drawer.dart';
import 'package:toast/screens/partials/heart_badge.dart';
import 'package:toast/screens/partials/main_appbar.dart';
import 'package:toast/screens/partials/switch_container.dart';
import 'package:toast/style/color_constants.dart';

class RoomScreen extends StatefulWidget {
  const RoomScreen({super.key});

  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  static const double _topMessageHeight = 30.0;

  @override
  Widget build(BuildContext context) {
    //  final double? screenHeight = MediaQuery.of(context).size.height;
    //  final double? appBarHeight = Scaffold.of(context).appBarMaxHeight;
    //  print('appBarHeight: ${appBarHeight}');
    //   print('appBarHeight: ${MediaQuery.of(context).size.height -    // total height
    //   kToolbarHeight -                      // top AppBar height
    //   MediaQuery.of(context).padding.top -  // top padding
    //   kBottomNavigationBarHeight   }');

    Widget _buildBadge(int index) {
      switch (index) {
        case 0:
          return HeartBadge(
            title: 'Match',
            gradientColors: ColorConstants.iconBrandLinerGradient,
            iconPath: 'assets/images/heart_match.svg',
          );
        case 1:
          return HeartBadge(
            title: 'Like',
            fillColor: ColorConstants.backgroundRedColor,
            fontColor: ColorConstants.backgroundNotiRedColor,
            iconPath: 'assets/images/heart_like.svg',
          );
        case 2:
          return HeartBadge(
            title: 'Connect',
            gradientColors: ColorConstants.iconUpgradeRadialGradient,
            isRadialGradient: true,
            iconPath: 'assets/images/heart_connect.svg',
          );
        default:
          return HeartBadge(
            title: 'You like',
            fillColor: ColorConstants.iconTertiaryColor,
            iconPath: 'assets/images/heart_you_like.svg',
          );
      }
    }

    return Scaffold(
      appBar: MainAppbar(title: 'Online Room'),
      drawer: AppDrawer(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: SizedBox(
              height: _topMessageHeight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Number of people participating is',
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                      color: ColorConstants.mainTextColor,
                    ),
                  ),
                  SizedBox(width: 8.0),
                  ColorTextContainer(
                    text: '58',
                    fontWeight: FontWeight.w500,
                    horizontalPadding: 8.0,
                    verticalPadding: 4.0,
                    fontSize: 16.0,
                    containerColor: ColorConstants.backgroundInfoBlueColor,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 3,
              itemBuilder: (context, index1) {
                return SizedBox(
                  height: 190.0,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 6,
                    itemBuilder: (context, index2) {
                      return Padding(
                        padding: EdgeInsets.only(
                          left: 8.0,
                          bottom: 16.0,
                          right: 8.0,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (BuildContext context) {
                                return ProfileBottomSheet(
                                  userId: index2.toString(),
                                );
                              },
                            );
                          },
                          child: Center(
                            child: Container(
                              decoration: BoxDecoration(
                                color: ColorConstants.backgroundSurfaceColor,
                                borderRadius: BorderRadius.circular(12.0),
                                border: Border.all(
                                  color: ColorConstants.borderButtonColor,
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Stack(
                                      alignment: Alignment.bottomCenter,
                                      clipBehavior: Clip.none,
                                      children: [
                                        Image.asset(
                                          'assets/images/temp/temp$index2.png',
                                        ),
                                        Positioned(
                                          bottom: -9.0,
                                          child: _buildBadge(index2),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10.0),
                                      child: Column(
                                        children: [
                                          Text(
                                            'Jenny',
                                            style: TextStyle(
                                              fontSize: 16.0,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                'Williams..., 26',
                                                style: TextStyle(
                                                  fontSize: 16.0,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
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
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10.0, bottom: 10.0),
            child: SwitchContainer(
              width: 127.0,
              onText: 'Join',
              offText: 'Leave',
              fontSize: 14.0,
              fontWeight: FontWeight.w600,
              onContainerColor: ColorConstants.backgroundInfoGreenColor,
              onTextColor: ColorConstants.iconSuccessColor,
              offContainerColor: ColorConstants.iconDisableColor,
              offTextColor: ColorConstants.mainTextColor,
              onPressedButton: (p0) {
                print('SWITCHED');
              },
            ),
          ),
        ],
      ),
    );
  }
}
