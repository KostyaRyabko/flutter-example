import 'dart:math';

import 'package:flutter/material.dart';
import 'package:toast/style/color_constants.dart';

class TimerWaveAnimation extends CustomPainter {
  final Animation<double> _animation;
  final Color waveColor = ColorConstants.iconTertiaryColor;

  TimerWaveAnimation(this._animation) : super(repaint: _animation);

  void circle(Canvas canvas, Rect rect, double value) {
    // if(value < 1)return;
    double opacity = ((1.0 - (value / 4.0))/4).clamp(0.0, 1.0);

    Color color = Color.from(alpha: opacity, red: waveColor.r, green: waveColor.g, blue: waveColor.b);

    double size = rect.width / 2;
    double area = size * size;
    double radius = sqrt(area * value / 4);
    final Paint paint = Paint()..color = color;
    canvas.drawCircle(rect.center, radius, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    Rect rect = Rect.fromLTRB(0.0, 0.0, size.width, size.height);

    for (int wave = 3; wave >= 0; wave--) {
      circle(canvas, rect, wave + _animation.value);
    }
  }

  @override
  bool shouldRepaint(TimerWaveAnimation oldDelegate) {
    return true;
  }
}
