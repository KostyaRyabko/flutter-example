import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/screens/partials/bottom_sheets/setup_date_bottom_sheet.dart';
import 'package:toast/screens/partials/color_text_container.dart';
import 'package:toast/screens/partials/drawer.dart';
import 'package:toast/screens/partials/main_appbar.dart';
import 'package:toast/style/color_constants.dart';
import '../../constants/enums.dart';
import '../partials/snackbar/custom_snackbar.dart';
import '../partials/snackbar/top_snack_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const double _topMessageHeight = 30.0;
  final List<int> _likesList = [];

  void _likeAction(imageIndex) {
    setState(() {
      if (_likesList.contains(imageIndex)) {
        _likesList.remove(imageIndex);
      } else {
        _likesList.add(imageIndex);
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
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (BuildContext context) {
            return SetupDateBottomSheet(
              title: 'Setup a date call',
              isShowBottomContainer: true,
              isMultiSelect: true,
              bottomButtonTitle: 'Next',
              onResult: (result) {
                if (context.canPop()) {
                  context.pop();
                }
              },
            );
          },
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppbar(icon: 'assets/images/logo_color_text.svg'),
      drawer: AppDrawer(),
      body: Container(
        decoration: BoxDecoration(
          color: ColorConstants.backgroundSurfaceColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20.0),
            topRight: Radius.circular(20.0),
          ),
        ),
        child: Column(
          children: [_buildTopMessage(), _buildScrollableProfiles()],
        ),
      ),
    );
  }

  Widget _buildTopMessage() {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: SizedBox(
        height: _topMessageHeight,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'This list will change after',
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
                color: ColorConstants.mainTextColor,
              ),
            ),
            const SizedBox(width: 8.0),
            ColorTextContainer(
              text: '23:59:50',
              fontWeight: FontWeight.w500,
              horizontalPadding: 8.0,
              verticalPadding: 4.0,
              fontSize: 16.0,
              containerColor: ColorConstants.backgroundInfoBlueColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScrollableProfiles() {
    return Flexible(
      fit: FlexFit.tight,
      flex: 15,
      child: Padding(
        padding: const EdgeInsets.only(left: 13.0, right: 13.0, top: 20.0),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(13.0),
          child: Column(
            children: List.generate(3, (outerIndex) => _buildProfileCard()),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20.0),
      padding: const EdgeInsets.only(bottom: 16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHorizontalProfileList(),
          const SizedBox(height: 20),
          _buildProfileInfoRow(),
        ],
      ),
    );
  }

  Widget _buildHorizontalProfileList() {
    return SizedBox(
      height: 440,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        padding: const EdgeInsets.symmetric(
          horizontal: 20.0,
        ).copyWith(top: 20.0),
        itemBuilder: (context, index) {
          final int imageIndex = index ~/ 2;
          return Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                index.isEven
                    ? _buildProfileImage(imageIndex)
                    : _buildAboutCard(),
                if (index == 0) _buildFullScreenIcon(context),
                if (index == 0) _buildLikeButton(imageIndex),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileImage(int index) {
    return AspectRatio(
      aspectRatio: 0.7,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          'assets/images/temp/profile$index.jpeg',
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildAboutCard() {
    return AspectRatio(
      aspectRatio: 0.7,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(15.0),
          color: const Color(0xFF919681),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader(
                'About',
                'assets/images/profile/cup_icon.svg',
              ),
              const SizedBox(height: 8),
              Text(
                people[0].about,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              _buildSectionHeader(
                'Passions',
                'assets/images/profile/pallete_icon.svg',
                true,
              ),
              const SizedBox(height: 8),
              Text(
                people[0].passion,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    String title,
    String iconPath, [
    bool white = false,
  ]) {
    return Row(
      children: [
        SvgPicture.asset(iconPath, color: white ? Colors.white : null),
        const SizedBox(width: 8.0),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildFullScreenIcon(BuildContext context) {
    return Positioned(
      top: 10,
      right: 10,
      child: GestureDetector(
        onTap: () {
          context.go('${Routes.home.path}/${Routes.userProfile.path}');
        },
        child: SvgPicture.asset(
          'assets/images/full_screen_icon.svg',
          width: 32,
          height: 32,
        ),
      ),
    );
  }

  Widget _buildLikeButton(int imageIndex) {
    return Positioned(
      bottom: 10.0,
      left: 10.0,
      child: GestureDetector(
        onTap: () {
          _likeAction(imageIndex);
        },
        child: SizedBox(
          width: 46.0,
          height: 46.0,
          child: SvgPicture.asset(
            _likesList.contains(imageIndex)
                ? 'assets/images/heart_active.svg'
                : 'assets/images/heart_disactive.svg',
          ),
        ),
      ),
    );
  }

  Widget _buildProfileInfoRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [_buildNameAndAge('Alexander McQu., ', '28')]),
          Row(
            children: [
              SvgPicture.asset('assets/images/crown.svg', width: 16.0),
              const SizedBox(width: 8.0),
              SvgPicture.asset('assets/images/blue_medal.svg', width: 16.0),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNameAndAge(String name, String age) {
    return Row(
      children: [
        Text(
          name,
          style: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.w600,
            color: ColorConstants.mainTextColor,
            letterSpacing: -0.3,
          ),
        ),
        Text(
          age,
          style: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.w600,
            color: ColorConstants.mainTextColor,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}

final List<Person> people = [
  Person(
    about: 'Straight men',
    aboutOne: 'Casual dating',
    aboutTwo: 'Long-term relationship',
    aboutThree: 'Graduate degree',
    passion: 'Traveling, pets, sports, coffee, music, books.',
    myHeight: '5”8 (185 cm)',
    iAm: 'Product manager',
  ),
];

class Person {
  final String about;
  final String aboutOne;
  final String aboutTwo;
  final String aboutThree;
  final String passion;
  final String myHeight;
  final String iAm;

  Person({
    required this.about,
    required this.aboutOne,
    required this.aboutTwo,
    required this.aboutThree,
    required this.passion,
    required this.myHeight,
    required this.iAm,
  });
}
