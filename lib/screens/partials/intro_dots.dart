import 'package:flutter/material.dart';
import 'package:toast/style/color_constants.dart';

class IntroDots extends StatefulWidget {
  final int totalDotCount;
  final int currentDotIndex;
  final double width;
  final double height;
  final double radius;
  const IntroDots({
    super.key,
    this.totalDotCount = 3,
    this.currentDotIndex = 0,
    this.width = 6.0,
    this.height = 6.0,
    this.radius = 3.0,
  });

  @override
  State<IntroDots> createState() => _IntroDotsState();
}

class _IntroDotsState extends State<IntroDots> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        widget.totalDotCount,
        (index) => Padding(
          padding: const EdgeInsets.all(1.5),
          child: Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              color:
                  index == widget.currentDotIndex
                      ? ColorConstants.introActiveDotColor
                      : ColorConstants.introPasiveDotColor,
              borderRadius: BorderRadius.all(Radius.circular(widget.radius)),
            ),
          ),
        ),
      ),
    );
  }
}
