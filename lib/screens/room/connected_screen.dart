import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:toast/screens/partials/confetti.dart';
import 'package:toast/style/color_constants.dart';

class ConnectedScreen extends StatefulWidget {
  const ConnectedScreen({super.key});

  @override
  State<ConnectedScreen> createState() => _ConnectedScreenState();
}

class _ConnectedScreenState extends State<ConnectedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.backgroundDarkColor,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback:
                      (bounds) => LinearGradient(
                        colors: ColorConstants.iconBrandLinerGradient,
                      ).createShader(
                        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                      ),
                  child: Text(
                    'Connected',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 50.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 44,
                            backgroundImage: AssetImage(
                              'assets/images/temp/avatar.png',
                            ),
                          ),
                          CircleAvatar(
                            radius: 44,
                            backgroundImage: AssetImage(
                              'assets/images/temp/profile0.jpeg',
                            ),
                          ),
                        ],
                      ),
                      SvgPicture.asset('assets/images/heart_connected.svg'),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20.0, bottom: 10.0),
                  child: Text(
                    'Congratulations',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  'Now you are able to chat, send messages and hop into calls immediately.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Confetti(),
        ],
      ),
    );
  }
}
