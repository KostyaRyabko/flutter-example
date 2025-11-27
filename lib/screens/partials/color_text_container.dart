import 'package:flutter/material.dart';
import 'package:toast/style/color_constants.dart';

class ColorTextContainer extends StatelessWidget {
  final Color containerColor;
  final Color textColor;
  final String text;
  final double fontSize;
  final double horizontalPadding;
  final double verticalPadding;
  final FontWeight fontWeight;
  const ColorTextContainer({
    super.key,
    this.containerColor = ColorConstants.introColorTextContainerColor,
    required this.text,
    this.textColor = ColorConstants.mainTextColor,
    this.fontSize = 12.0,
    this.fontWeight = FontWeight.w600,
    this.horizontalPadding = 12.0,
    this.verticalPadding = 6.0, 
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.all(Radius.circular(14.0)),
      ),

      child: Padding(
        padding: EdgeInsets.fromLTRB(horizontalPadding, verticalPadding, horizontalPadding, verticalPadding),
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize,
            fontWeight: fontWeight,
          ),
        ),
      ),
    );
  }
}
