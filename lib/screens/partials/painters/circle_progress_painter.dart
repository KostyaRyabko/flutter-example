import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:toast/style/color_constants.dart';

class CircleProgressPainter extends CustomPainter {
  final double percentage;
  final double strokeWidth;
  final bool isLinerGradient;
  final StrokeCap strokeCap;
  final List<Color> gradientListColor;

  CircleProgressPainter( {
    required this.strokeWidth,
    required this.percentage,
    this.isLinerGradient = true, 
    this.strokeCap = StrokeCap.butt,
    this.gradientListColor = const [
      ColorConstants.iconSuccessColor,
      ColorConstants.iconSuccessColor,
      ColorConstants.iconSuccessColor,
    ],
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0.0, 0.0, size.width, size.height);
    Gradient gradient = SweepGradient(
      startAngle: 3 * math.pi / 2,
      endAngle: 7 * math.pi / 2,
      tileMode: TileMode.repeated,
      colors: gradientListColor,
    );
    if(isLinerGradient){
    gradient = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: gradientListColor,
      );
    }
    final Offset center = size.center(Offset.zero);
    final Size constrainedSize = Size(
      size.width - strokeWidth,
      size.height - strokeWidth,
    );
    size - Offset(strokeWidth, strokeWidth);
    final shortestSide = math.min(
      constrainedSize.width,
      constrainedSize.height,
    );
    final foregroundPaint =
        Paint()
          ..strokeWidth = strokeWidth
          ..strokeCap = strokeCap
          ..style = PaintingStyle.stroke
          ..shader = gradient.createShader(rect);
    final radius = (shortestSide / 2);

    // Start at the top. 0 radians represents the right edge
    const double startAngle = -(2 * math.pi);
    final double sweepAngle = (2 * math.pi * percentage);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      foregroundPaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    final oldPainter = (oldDelegate as CircleProgressPainter);
    return oldPainter.percentage != percentage;
  }
}
