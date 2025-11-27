import 'package:flutter/material.dart';
import 'package:toast/style/color_constants.dart';

class PageTitle extends StatelessWidget {
  final String title;
  final double? titleFontSize;
  final double? descriptionFontSize;
  final String? description;
  const PageTitle({
    super.key,
    required this.title,
    this.description,
    this.titleFontSize = 24.0,
    this.descriptionFontSize = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: titleFontSize,
            fontWeight: FontWeight.w600,
            color: ColorConstants.mainTextColor,
          ),
        ),
        description != null
            ? Text(
              description!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: descriptionFontSize,
                fontWeight: FontWeight.w500,
                color: ColorConstants.mainTextColor,
              ),
            )
            : Container(),
      ],
    );
  }
}
