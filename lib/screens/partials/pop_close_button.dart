import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class PopCloseButton extends StatelessWidget {
  final double width;
  final double height;
  final Color backGroundColor;
  final Color? iconColor;
  const PopCloseButton({
    super.key,
    this.width = 40.0,
    this.height = 40.0,
    this.backGroundColor = Colors.transparent,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (context.canPop()) {
          context.pop();
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: backGroundColor,
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Center(
            child: SvgPicture.asset(
              'assets/images/close_icon.svg',
              colorFilter:
                  iconColor != null
                      ? ColorFilter.mode(iconColor!, BlendMode.srcIn)
                      : null,
            ),
          ),
        ),
      ),
    );
  }
}
