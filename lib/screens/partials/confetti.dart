import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class Confetti extends StatefulWidget {
  final bool showBackground;

  const Confetti({super.key, this.showBackground = true});

  @override
  State<Confetti> createState() => _ConfettiState();
}

class _ConfettiState extends State<Confetti> {
  late ConfettiController _controllerBottomCenter;

  @override
  void initState() {
    super.initState();
    _controllerBottomCenter = ConfettiController(
      duration: const Duration(seconds: 2),
    );
    Future.delayed(const Duration(seconds: 1), (() {
      setState(() {
        _controllerBottomCenter.play();
      });
    }));
    _controllerBottomCenter.addListener(() {
      print(_controllerBottomCenter.state);
    });
  }

  @override
  void dispose() {
    _controllerBottomCenter.dispose();
    super.dispose();
  }

  @override
  build(BuildContext context) {
    return Positioned(
      left: MediaQuery.of(context).size.width / 2,
      bottom: 300.0,
      child: ConfettiWidget(
        confettiController: _controllerBottomCenter,
        // blastDirectionality: BlastDirectionality.explosive,
        blastDirection: -pi / 2,
        emissionFrequency: 0.02,
        numberOfParticles: 200,
        maxBlastForce: 30,
        minBlastForce: 1,
        gravity: 0.01,
        minimumSize: const Size(2, 1),
        maximumSize: const Size(12, 8),
      ),
    );
  }
}
