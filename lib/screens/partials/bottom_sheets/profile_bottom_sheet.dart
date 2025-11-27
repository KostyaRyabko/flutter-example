import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/pop_close_button.dart';
import 'package:toast/style/color_constants.dart';

class ProfileBottomSheet extends StatefulWidget {
  final String userId;
  const ProfileBottomSheet({super.key, required this.userId});

  @override
  State<ProfileBottomSheet> createState() => _ProfileBottomSheetState();
}

class _ProfileBottomSheetState extends State<ProfileBottomSheet> {
  Widget _topContainer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 50.0,
          decoration: BoxDecoration(
            color: ColorConstants.backgroundSurfaceColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(32.0),
              topRight: Radius.circular(32.0),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(right: 35.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PopCloseButton(),
                SvgPicture.asset('assets/images/vertical_dots_icon.svg'),
              ],
            ),
          ),
        ),
        Divider(),
      ],
    );
  }

  Widget _textSheet(ScrollController scrollController) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.backgroundSurfaceColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      child: Column(
        children: [
          _topContainer(),
          Flexible(
            fit: FlexFit.tight,
            flex: 15,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 13.0,
                right: 13.0,
                top: 20.0,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: 555,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Stack(
                              children: [
                                ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: 5,
                                  padding: const EdgeInsets.only(
                                    top: 20.0,
                                    left: 20.0,
                                  ),
                                  itemBuilder: (context, index) {
                                    return Column(
                                      children: [
                                        SizedBox(
                                          height: 440,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              right: 16.0,
                                            ),
                                            child: Stack(
                                              children: [
                                                AspectRatio(
                                                  aspectRatio: 0.7,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                          Radius.circular(16),
                                                        ),
                                                    child: Image.asset(
                                                      fit: BoxFit.cover,
                                                      'assets/images/temp/profile$index.jpeg',
                                                    ),
                                                  ),
                                                ),
                                                Positioned.fill(
                                                  child: Align(
                                                    alignment:
                                                        Alignment.topRight,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                            top: 10.0,
                                                            right: 10.0,
                                                          ),
                                                      child: SizedBox(
                                                        width: 32.0,
                                                        height: 32.0,
                                                        child: SvgPicture.asset(
                                                          'assets/images/full_screen_icon.svg',
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                Positioned(
                                  bottom: 0.0,
                                  left: 30.0,
                                  child: SizedBox(
                                    width: 46.0,
                                    height: 46.0,
                                    child: SvgPicture.asset(
                                      'assets/images/heart_active.svg',
                                      // 'assets/images/heart_disactive.svg',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(
                              left: 20.0,
                              right: 20.0,
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Cameron Williams..., ',
                                      style: TextStyle(
                                        fontSize: 24.0,
                                        fontWeight: FontWeight.w600,
                                        color: ColorConstants.mainTextColor,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          'assets/images/crown.svg',
                                          width: 16.0,
                                        ),
                                        SizedBox(width: 8.0),
                                        SvgPicture.asset(
                                          'assets/images/blue_medal.svg',
                                          width: 16.0,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(
                                      '36',
                                      style: TextStyle(
                                        fontSize: 24.0,
                                        fontWeight: FontWeight.w600,
                                        color: ColorConstants.mainTextColor,
                                        letterSpacing: -0.3,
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
                  ],
                ),
              ),
            ),
          ),
          Spacer(),
          MainButton(title: 'Invite to Call', onPressedButton: () {}),
          Spacer(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.95,
      maxChildSize: 0.95,
      minChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return _textSheet(scrollController);
      },
    );
  }
}
