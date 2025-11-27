import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';


class BackIconButton extends StatelessWidget {
  const BackIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40.0,
      height: 40.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.0),
        color: Colors.white.withAlpha(60),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 8.0),
          child: SvgPicture.asset('assets/images/back_arrow.svg'),
        ),
      ),
    );
  }
}
