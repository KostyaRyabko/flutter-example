import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:toast/style/color_constants.dart';

class FavoriteButton extends StatefulWidget {
  final String? count;
  final VoidCallback? onPressedButton;
  const FavoriteButton({super.key, this.onPressedButton, this.count});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        GestureDetector(
          onTap: widget.onPressedButton,
          child: SvgPicture.asset(
            width: 40.0,
            height: 40.0,
            'assets/images/heart_appbar_action.svg',
          ),
        ),
        if (widget.count != null)
          Container(
            width: 16.0,
            height: 16.0,
            decoration: BoxDecoration(
              color: ColorConstants.iconInfoColor,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Center(
              child: Text(
                widget.count!,
                style: const TextStyle(
                  fontSize: 8.0,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
