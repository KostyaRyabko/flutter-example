import 'package:flutter/material.dart';

class CustomSnackbar extends StatefulWidget {
  final Widget contentWidget;
  final Color backgroundColor;
  final double borderRadius;
  final double contentPadding;
  const CustomSnackbar({
    super.key,
    required this.contentWidget,
    this.backgroundColor = Colors.white,
    this.contentPadding = 16.0,
    this.borderRadius = 12.0,
  });

  @override
  State<CustomSnackbar> createState() => _CustomSnackbarState();
}

class _CustomSnackbarState extends State<CustomSnackbar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25),
            offset: Offset(0, 4),
            spreadRadius: 0,
            blurRadius: 8,
          ),
                    BoxShadow(
            color: Colors.black.withAlpha(25),
            offset: Offset(0, 0),
            spreadRadius: 0,
            blurRadius: 2,
          ),
        ],
      ),
      width: double.infinity,
      child: Material(
        child: Stack(
          children: [
            Container(
              color: widget.backgroundColor,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(widget.contentPadding),
                  child: widget.contentWidget,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
