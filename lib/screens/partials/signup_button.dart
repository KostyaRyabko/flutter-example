import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignupButton extends StatelessWidget {
  final String title;
  final String imagePath;
  final double width;
  final double height;
  final VoidCallback? onPressedButton;
  const SignupButton({
    super.key,
    required this.title,
    required this.imagePath,
    this.width = double.infinity,
    this.height = 48.0,
    required this.onPressedButton,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressedButton,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(imagePath),
            SizedBox(width: 10.0),
            Text(
              title,
              style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
