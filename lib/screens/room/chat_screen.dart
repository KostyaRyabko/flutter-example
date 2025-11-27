import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:toast/screens/partials/chat/color_chat_container.dart';
import 'package:toast/screens/partials/chat/simple_chat_container.dart';
import 'package:toast/style/color_constants.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.backgroundSurfaceColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {},
              child: SizedBox(
                width: 24.0,
                height: 24.0,
                child: Center(
                  child: SvgPicture.asset('assets/images/back_arrow.svg'),
                ),
              ),
            ),
            Flexible(
              flex: 3,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: CircleAvatar(
                      radius: 16.0,
                      backgroundImage: AssetImage(
                        'assets/images/temp/profile0.jpeg',
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Cameron',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'Williamson',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Flexible(
              flex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: SvgPicture.asset(
                      'assets/images/phone_icon.svg',
                      width: 20.0,
                      height: 20.0,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: SvgPicture.asset(
                      'assets/images/vertical_dots_icon.svg',
                      width: 5.0,
                      height: 22.0,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                // SliverAppBar(floating: true, title: Text('Sticky Headers')),
                SliverList(
                  delegate: SliverChildBuilderDelegate(childCount: 1, (
                    BuildContext context,
                    int index,
                  ) {
                    return Column(
                      children: [
                        Container(),
                        ListView(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(
                                40.0,
                                20.0,
                                40.0,
                                20.0,
                              ),
                              child: Column(
                                children: [
                                  Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          CircleAvatar(
                                            radius: 44,
                                            backgroundImage: AssetImage(
                                              'assets/images/temp/profile0.jpeg',
                                            ),
                                          ),
                                          CircleAvatar(
                                            radius: 44,
                                            backgroundImage: AssetImage(
                                              'assets/images/temp/avatar.png',
                                            ),
                                          ),
                                        ],
                                      ),
                                      SvgPicture.asset(
                                        'assets/images/heart_connected.svg',
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 30.0),
                                    child: Text(
                                      '🎉 You and 🤩 Wow!',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Cameron Williamson connected in Online Room',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 10.0,
                                      bottom: 20.0,
                                    ),
                                    child: Text(
                                      '4:00pm 12.Nov.2024',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color:
                                            ColorConstants.secondaryTextColor,
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SimpleChatContainer(
                                  message: 'Hi there! You’re so cute 😍',
                                ),
                              ],
                            ),
                            SizedBox(height: 10.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SimpleChatContainer(
                                  message: 'Thank you for wonderfull call time',
                                ),
                              ],
                            ),
                            SizedBox(height: 10.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SimpleChatContainer(
                                  message: '🌹 I love your voice',
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 10.0,
                                bottom: 20.0,
                              ),
                              child: Text(
                                '4:00pm 12.Nov.2024',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: ColorConstants.secondaryTextColor,
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            Row(
                              spacing: 8.0,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  '3h41 pm',
                                  style: TextStyle(
                                    color: ColorConstants.secondaryTextColor,
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                ColorChatContainer(
                                  message: 'Call invitation complete',
                                  icon: SvgPicture.asset(
                                    'assets/images/phone_message_icon.svg',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    );
                  }),
                ),
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: 68.0,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(13),
                    blurRadius: 10.0,
                    offset: Offset(0, -2.0),
                    spreadRadius: 5,
                  ),
                  BoxShadow(
                    color: Colors.black.withAlpha(25),
                    blurRadius: 2.0,
                    offset: Offset(0, -1.0),
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Flexible(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SvgPicture.asset('assets/images/bell_icon.svg'),
                        SvgPicture.asset('assets/images/microphone_icon.svg'),
                        SvgPicture.asset('assets/images/chat_image_icon.svg'),
                      ],
                    ),
                  ),
                  Flexible(
                    child: TextField(
                      onChanged: (p0) {},

                      decoration: InputDecoration(
                        prefixIcon: SizedBox(
                          width: 30.0,
                          height: 30.0,
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/images/smile_icon.svg',
                            ),
                          ),
                        ),
                        hintText: 'Say something...',
                        hintStyle: TextStyle(
                          color: ColorConstants.mainTextColor,
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                        fillColor: ColorConstants.backgroundSurfaceColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(23.0),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(23.0),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(23.0),
                          borderSide: BorderSide.none,
                        ),
                        // errorBorder: InputBorder.none,
                        // disabledBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
