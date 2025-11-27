import 'dart:math' as math;
import 'package:flutter/material.dart';

class OnboardAnimation extends StatefulWidget {
  final Alignment start;
  final Alignment end;
  final bool reverse;
  final double angle;
  final int duration;
  final Curve curve;

  const OnboardAnimation({
    super.key,
    required this.start,
    required this.end,
    this.reverse = false,
    this.angle = 0,
    this.duration = 1,
    this.curve = Curves.linear,
  });

  @override
  State<OnboardAnimation> createState() => _OnboardAnimationState();
}

class _OnboardAnimationState extends State<OnboardAnimation>
    with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: Duration(seconds: widget.duration),
    vsync: this,
  )..repeat(reverse: widget.reverse);
  late final Animation<AlignmentGeometry> _animation = Tween<AlignmentGeometry>(
    begin: widget.start,
    end: widget.end,
  ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlignTransition(
      alignment: _animation,
      child: Transform.rotate(
        angle: -(math.pi / 180) * widget.angle,
        child: Image.asset(
          'assets/images/onboard/hand_image.png',
          height: 150.0,
        ),
      ),
    );
  }
}
