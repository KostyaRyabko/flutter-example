import 'package:flutter/material.dart';
import 'package:toast/style/color_constants.dart';

class ColorChatContainer extends StatefulWidget {
  final Color containerColor;
  final Widget? icon;
  final String message;
  const ColorChatContainer({
    super.key,
    this.containerColor = ColorConstants.backgroundInfoGreenColor,
    this.icon,
    required this.message,
  });

  @override
  State<ColorChatContainer> createState() => _ColorChatContainerState();
}

class _ColorChatContainerState extends State<ColorChatContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: widget.containerColor,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Row(
        spacing: 8.0,
        children: [
          widget.icon != null ? widget.icon! : Container(),
          Text(
            widget.message,
            style: TextStyle(
              color: ColorConstants.mainTextColor,
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
