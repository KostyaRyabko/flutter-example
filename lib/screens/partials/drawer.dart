import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/screens/partials/painters/circle_progress_painter.dart';
import 'package:toast/screens/partials/color_text_container.dart';
import 'package:toast/screens/partials/dialogs/blur_dialog.dart';
import 'package:toast/screens/partials/switch_container.dart';
import 'package:toast/style/color_constants.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  int _selectedIndex = 0;
  final double _avatarSize = 92.0;
  final double _strokeWidth = 2.0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: ColorConstants.backgroundSurfaceColor,
      child: Column(
        children: [
          SizedBox(
            height: 290.0,
            child: DrawerHeader(
              decoration: BoxDecoration(color: Colors.white),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: _avatarSize,
                        height: _avatarSize,
                        child: CustomPaint(
                          painter: CircleProgressPainter(
                            strokeWidth: _strokeWidth,
                            percentage: 0.4,
                          ),
                          child: Center(
                            child: SizedBox(
                              width: _avatarSize - (_strokeWidth * 2),
                              height: _avatarSize - (_strokeWidth * 2),
                              child: CircleAvatar(
                                backgroundImage: AssetImage(
                                  'assets/images/temp/avatar.png',
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20.0, bottom: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/images/crown.svg',
                              width: 16.00,
                            ),
                            SizedBox(width: 20.0),
                            SvgPicture.asset(
                              'assets/images/blue_medal.svg',
                              width: 16.00,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'Alexander McQueen',
                        style: TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.w700,
                          color: ColorConstants.mainTextColor,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ],
                  ),
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        onTap: () {
                          if (context.canPop()) {
                            context.pop();
                          }
                        },
                        child: SizedBox(
                          width: 30.0,
                          height: 30.0,
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/images/back_arrow.svg',
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Your status',
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w700,
                                color: ColorConstants.mainTextColor,
                              ),
                            ),
                            SwitchContainer(
                              onIconPath: 'assets/images/sun_icon.svg',
                              offIconPath: 'assets/images/moon_icon.svg',
                              width: 203,
                              onText: 'Online',
                              offText: 'Offline',
                              onPressedButton: (isOn) {
                                if (isOn) {
                                  showDialog(
                                    barrierColor: Colors.transparent,
                                    context: context,
                                    builder: (context) {
                                      return BlurDialog(
                                        content: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SizedBox(
                                              width: 64.0,
                                              height: 64.0,
                                              child: CustomPaint(
                                                painter: CircleProgressPainter(
                                                  strokeWidth: _strokeWidth,
                                                  percentage: 0.4,
                                                ),
                                                child: Center(
                                                  child: SizedBox(
                                                    width:
                                                        64.0 -
                                                        (_strokeWidth * 2),
                                                    height:
                                                        64.0 -
                                                        (_strokeWidth * 2),
                                                    child: CircleAvatar(
                                                      backgroundImage: AssetImage(
                                                        'assets/images/temp/avatar.png',
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            ColorTextContainer(containerColor : ColorConstants.backgroundInfoGreenColor, text: '40% profile',),
                                            Padding(
                                              padding: const EdgeInsets.only(top: 25.0),
                                              child: const Text(
                                                'Complete your profile to join in Online room',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 16.0,
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      ColorConstants
                                                          .mainTextColor,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ),

                      selected: _selectedIndex == 0,
                      onTap: () {
                        _onItemTapped(0);
                        context.pop();
                      },
                    ),
                    Divider(),
                  ],
                ),
                Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Your profile: 40%',
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w700,
                                color: ColorConstants.mainTextColor,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14.0),
                                gradient: LinearGradient(
                                  colors: ColorConstants.iconBrandLinerGradient,
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  tileMode: TileMode.clamp,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  12.0,
                                  4.0,
                                  12.0,
                                  6.0,
                                ),
                                child: const Text(
                                  'Complete',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w500,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      selected: _selectedIndex == 1,
                      onTap: () {
                        _onItemTapped(1);
                        context.pop();
                      },
                    ),
                    Divider(),
                  ],
                ),
                Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Setting',
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w700,
                                color: ColorConstants.mainTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      selected: _selectedIndex == 2,
                      onTap: () {
                        _onItemTapped(2);
                        context.pop();
                      },
                    ),
                    Divider(),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24.0),
            child: InkWell(
              onTap: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Log out',
                    style: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w600,
                      color: ColorConstants.mainTextColor,
                    ),
                  ),
                  SizedBox(width: 10.0),
                  SvgPicture.asset('assets/images/logout_icon.svg'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
