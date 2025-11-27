import 'package:flutter/material.dart';
import 'package:toast/style/color_constants.dart';

class SimpleChatContainer extends StatefulWidget {
  final String message;
  const SimpleChatContainer({super.key, required this.message});

  @override
  State<SimpleChatContainer> createState() => _SimpleChatContainerState();
}

class _SimpleChatContainerState extends State<SimpleChatContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 8.0),
      decoration: BoxDecoration(
        color: ColorConstants.textTertiaryColor,
        borderRadius: BorderRadius.circular(17.0),
      ),
      child: Text(
        widget.message,
        style: TextStyle(
          color: ColorConstants.mainTextColor,
          fontSize: 16.0,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
