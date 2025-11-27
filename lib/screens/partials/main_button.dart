import 'package:flutter/material.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/style/color_constants.dart';

class MainButton extends StatefulWidget {
  final String title;
  final ButtonType type;
  final double width;
  final double height;
  final double buttonFontSize;
  final FontWeight buttonFontWeight;
  final bool isShadow;
  final VoidCallback? onPressedButton;
  const MainButton({
    super.key,
    required this.title,
    this.type = ButtonType.enabledButton,
    this.width = 220,
    this.height = 56,
    required this.onPressedButton,
    this.isShadow = true,
    this.buttonFontSize = 16.0,
    this.buttonFontWeight = FontWeight.w700,
  });

  @override
  State<MainButton> createState() => _MainButtonState();
}

class _MainButtonState extends State<MainButton> {
  Widget _buttonsType(ButtonType buttonType) {
    Widget outlineButton = SizedBox(
      width: widget.width,
      height: widget.height,
      child: OutlinedButton(
        onPressed: widget.onPressedButton,
        child: Text(
          widget.title,
          style: TextStyle(
            color: ColorConstants.mainTextColor,
            fontSize: widget.buttonFontSize,
            height: 1.5,
            fontWeight: widget.buttonFontWeight,
          ),
        ),
      ),
    );
    Widget disabledButton = SizedBox(
      width: widget.width,
      height: widget.height,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(27.0),
          color: ColorConstants.iconDisableColor,
        ),
        child: TextButton(
          onPressed: widget.onPressedButton,
          child: Text(
            widget.title,
            style: TextStyle(
              color: Colors.white,
              fontSize: widget.buttonFontSize,
              height: 1.5,
              fontWeight: widget.buttonFontWeight,
            ),
          ),
        ),
      ),
    );
    Widget enabledButton = SizedBox(
      width: widget.width,
      height: widget.height,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(27.0),
          gradient: LinearGradient(
            colors: ColorConstants.iconBrandLinerGradient,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            tileMode: TileMode.clamp,
          ),
          boxShadow:
              widget.isShadow
                  ? [
                    BoxShadow(
                      color: Colors.black.withAlpha(35),
                      spreadRadius: -8,
                      blurRadius: 10,
                      offset: Offset(0, 8),
                    ),
                    BoxShadow(
                      color: Colors.black.withAlpha(35),
                      spreadRadius: 0,
                      blurRadius: 2,
                      offset: Offset(0, 2),
                    ),
                  ]
                  : [],
        ),
        child: TextButton(
          onPressed: widget.onPressedButton,
          child: Text(
            widget.title,
            style: TextStyle(
              color: Colors.white,
              fontSize: widget.buttonFontSize,
              height: 1.5,
              fontWeight: widget.buttonFontWeight,
            ),
          ),
        ),
      ),
    );

    Widget greyButton = SizedBox(
      width: widget.width,
      height: widget.height,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          border: Border.all(
            color: ColorConstants.borderButtonColor,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(27.0),
          color: ColorConstants.backgroundSurfaceColor,
        ),
        child: TextButton(
          onPressed: widget.onPressedButton,
          child: Text(
            widget.title,
            style: TextStyle(
              color: ColorConstants.mainTextColor,
              fontSize: widget.buttonFontSize,
              height: 1.5,
              fontWeight: widget.buttonFontWeight,
            ),
          ),
        ),
      ),
    );

    Widget textInfoButton = SizedBox(
      width: widget.width,
      height: widget.height,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(27.0),
          color: ColorConstants.textInfoOrangeColor,
          boxShadow:
          widget.isShadow
              ? [
            BoxShadow(
              color: Colors.black.withAlpha(35),
              spreadRadius: -8,
              blurRadius: 10,
              offset: Offset(0, 8),
            ),
            BoxShadow(
              color: Colors.black.withAlpha(35),
              spreadRadius: 0,
              blurRadius: 2,
              offset: Offset(0, 2),
            ),
          ]
              : [],
        ),
        child: TextButton(
          onPressed: widget.onPressedButton,
          child: Text(
            widget.title,
            style: TextStyle(
              color: Colors.white,
              fontSize: widget.buttonFontSize,
              height: 1.5,
              fontWeight: widget.buttonFontWeight,
            ),
          ),
        ),
      ),
    );

    switch (buttonType) {
      case ButtonType.disableButton:
        return disabledButton;
      case ButtonType.enabledButton:
        return enabledButton;
      case ButtonType.outlineButton:
        return outlineButton;
      case ButtonType.greyButton:
        return greyButton;
      case ButtonType.textInfoButton:
        return textInfoButton;
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buttonsType(widget.type);
  }
}
