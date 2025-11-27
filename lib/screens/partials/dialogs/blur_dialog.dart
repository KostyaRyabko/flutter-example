import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/style/color_constants.dart';

class BlurDialog extends StatefulWidget {
  final VoidCallback? onPressedButton;
  final Widget content;
  const BlurDialog({super.key, this.onPressedButton, required this.content});

  @override
  State<BlurDialog> createState() => _BlurDialogState();
}

class _BlurDialogState extends State<BlurDialog> {
  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Dialog(
        insetPadding: EdgeInsets.all(35.0),
        child: Container(
          width: double.infinity,
          height: 394.0,
          decoration: BoxDecoration(
            color: ColorConstants.backgroundSurfaceColor,
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Stack(
            alignment: Alignment.topLeft,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 40.0, right: 40.0),
                    child: widget.content,
                  ),
                  SizedBox(height: 60),
                  MainButton(
                    onPressedButton: () {
                      if (context.canPop()) {
                        context.pop();
                      }
                    },
                    title: 'Go to profile',
                  ),
                ],
              ),
              Positioned.fill(
                top: 12.0,
                left: 12.0,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      }
                    },
                    child: SizedBox(
                      width: 24.0,
                      height: 24.0,
                      child: Center(
                        child: SvgPicture.asset(
                          width: 14.0,
                          height: 14.0,
                          'assets/images/close_icon.svg',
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
    );
  }
}
