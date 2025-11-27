import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:toast/style/color_constants.dart';

class HeartBadge extends StatefulWidget {
  final String title;
  final String iconPath;
  final double badgeFontSize;
  final Color fontColor;
  final FontWeight badgeFontWeight;
  final Color? fillColor;
  final bool isRadialGradient;
  final List<Color>? gradientColors;
  const HeartBadge({
    super.key,
    required this.title,
    required this.iconPath,
    this.fillColor,
    this.gradientColors,
    this.badgeFontSize = 10.0,
    this.badgeFontWeight = FontWeight.w700,
    this.isRadialGradient = false, 
    this.fontColor = Colors.white,
  }) : assert(
         (fillColor == null && gradientColors != null) ||
             (fillColor != null && gradientColors == null),
         'Either fillColor or lianerGradientColors must be provided, not both.',
       );

  @override
  State<HeartBadge> createState() => _HeartBadgeState();
}

class _HeartBadgeState extends State<HeartBadge> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 18.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        gradient:
            widget.fillColor == null && widget.gradientColors != null
                ? widget.isRadialGradient
                    ? RadialGradient(
                      center: Alignment.centerRight,
                      radius: 3.0,
                      colors: ColorConstants.iconUpgradeRadialGradient,
                    )
                    : LinearGradient(
                      colors: ColorConstants.iconBrandLinerGradient,
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      tileMode: TileMode.clamp,
                    )
                : null,
        color:
            widget.fillColor != null && widget.gradientColors == null
                ? widget.fillColor
                : Colors.black,
      ),
      child: Row(
        children: [
          SvgPicture.asset(widget.iconPath),
          Padding(
            padding: const EdgeInsets.only(left: 4.0, right: 8.0),
            child: Text(
              widget.title,
              style: TextStyle(
                color: widget.fontColor,
                fontSize: widget.badgeFontSize,
                height: 0.8,
                fontWeight: widget.badgeFontWeight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
