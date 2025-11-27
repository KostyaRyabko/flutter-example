import 'package:flutter/material.dart';
import '../../../style/color_constants.dart';

class DashedLinePainter extends CustomPainter {
  final double dashHeight;
  final double dashSpacing;
  final Paint _paint;

  DashedLinePainter({this.dashHeight = 4, this.dashSpacing = 3})
      : _paint = Paint()
    ..color = ColorConstants.introActiveDotColor
    ..strokeWidth = 1
    ..style = PaintingStyle.stroke;

  @override
  void paint(Canvas canvas, Size size) {
    double y = 0;
    while (y < size.height) {
      canvas.drawLine(Offset(0, y), Offset(0, y + dashHeight), _paint);
      y += dashHeight + dashSpacing;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
