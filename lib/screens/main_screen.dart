import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/home/home_screen.dart';
import 'package:toast/screens/room/room_screen.dart';
import 'package:toast/style/color_constants.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  bool _showNewUserOnboard = true;

  @override
  void initState() {
    getShowOnboard();
    super.initState();
  }

  Future<void> getShowOnboard() async {
    final prefs = await SharedPreferences.getInstance();

    final showHomeOnboard = prefs.getBool('show_home_onboard') ?? false;
    final showNewUserOnboard = prefs.getBool('show_new_user_onboard') ?? false;

    setState(() {
      _showNewUserOnboard = showNewUserOnboard;
    });

    if (showHomeOnboard && _currentIndex == 0) {
      context.pushReplacement(Routes.homeOnboard.path);
    }
  }

  final pages = [
    const HomeScreen(),
    const RoomScreen(),
    const Center(child: Text('Schedule')),
    const Center(child: Text('Match')),
  ];

  BottomNavigationBarItem _bottomNavigationBarItem({
    required SvgPicture icon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      label: '',
      icon: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          if (label != '')
            Text(
              label,
              style: const TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.w600,
                color: ColorConstants.secondaryTextColor,
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: <BottomNavigationBarItem>[
          _bottomNavigationBarItem(
            icon:
                _currentIndex == 0
                    ? SvgPicture.asset('assets/images/active_home_icon.svg')
                    : SvgPicture.asset('assets/images/bottom_home_icon.svg'),
            label: _currentIndex == 0 ? '' : 'Home',
          ),
          _bottomNavigationBarItem(
            icon:
                _currentIndex == 1
                    ? SvgPicture.asset('assets/images/active_room_icon.svg')
                    : SvgPicture.asset('assets/images/bottom_room_icon.svg'),
            label: _currentIndex == 1 ? '' : 'Online room',
          ),
          _bottomNavigationBarItem(
            icon:
                _currentIndex == 2
                    ? SvgPicture.asset('assets/images/active_schedule_icon.svg')
                    : SvgPicture.asset(
                      'assets/images/bottom_schedule_icon.svg',
                    ),
            label: _currentIndex == 2 ? '' : 'Schedule',
          ),
          _bottomNavigationBarItem(
            icon:
                _currentIndex == 3
                    ? SvgPicture.asset('assets/images/active_match_icon.svg')
                    : SvgPicture.asset('assets/images/bottom_match_icon.svg'),
            label: _currentIndex == 3 ? '' : 'Match',
          ),
        ],
        currentIndex: _currentIndex,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        backgroundColor: Colors.white,
        onTap: (value) {
          setState(() => _currentIndex = value);
          if (value == 1 && _showNewUserOnboard) {
            context.pushReplacement(Routes.newUserOnboard.path);
          }
        },
      ),
    );
  }
}
