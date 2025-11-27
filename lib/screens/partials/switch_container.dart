import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:toast/style/color_constants.dart';

class SwitchContainer extends StatefulWidget {
  final bool isSwitched;
  final double width;
  final Color onContainerColor;
  final Color offContainerColor;
  final Color onTextColor;
  final Color offTextColor;
  final Color onIconColor;
  final Color offIconColor;
  final String onText;
  final String offText;
  final String? onIconPath;
  final String? offIconPath;
  final double fontSize;
  final FontWeight fontWeight;
  final Function(bool) onPressedButton;
  const SwitchContainer({
    super.key,
    required this.width,
    required this.onText,
    required this.offText,
    this.onContainerColor = ColorConstants.backgroundInfoOrangeColor,
    this.offContainerColor = ColorConstants.iconDisableColor,
    this.onTextColor = ColorConstants.textInfoOrangeColor,
    this.offTextColor = ColorConstants.mainTextColor,
    this.onIconColor = ColorConstants.iconTertiaryColor,
    this.offIconColor = ColorConstants.iconMainColor,
    this.onIconPath,
    this.offIconPath,
    this.fontSize = 14.0,
    this.fontWeight = FontWeight.w600,
    this.isSwitched = false,
    required this.onPressedButton,
  })
  // : assert(onIconPath == null && offIconPath == null, 'Both icons cannot be null')
  ;

  @override
  State<SwitchContainer> createState() => _SwitchContainerState();
}

class _SwitchContainerState extends State<SwitchContainer> {
  bool currentPosition = false;
  String switchText = '';
  @override
  void initState() {
    currentPosition = widget.isSwitched;
    if (currentPosition) {
      switchText = widget.onText;
    } else {
      switchText = widget.offText;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        currentPosition = !currentPosition;
        widget.onPressedButton(currentPosition);
        setState(() {
          if (currentPosition) {
            switchText = widget.onText;
          } else {
            switchText = widget.offText;
          }
        });
      },
      child: Container(
        width: widget.width,
        height: 36.0,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(24.0)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 12.0, right: 12.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        widget.onIconPath != null
                            ? SvgPicture.asset(widget.onIconPath!)
                            : Container(),
                        Text(
                          widget.onText,
                          style: TextStyle(
                            color: ColorConstants.textDisableColor,
                            fontSize: widget.fontSize,
                            fontWeight: widget.fontWeight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 12.0, right: 12.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        widget.offIconPath != null
                            ? SvgPicture.asset(widget.offIconPath!)
                            : Container(),
                        Text(
                          widget.offText,
                          style: TextStyle(
                            color: ColorConstants.textDisableColor,
                            fontSize: widget.fontSize,
                            fontWeight: widget.fontWeight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              AnimatedAlign(
                duration: const Duration(milliseconds: 250),
                curve: Curves.decelerate,
                alignment:
                    currentPosition
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                child: Container(
                  decoration: BoxDecoration(
                    color:
                        currentPosition
                            ? widget.onContainerColor
                            : widget.offContainerColor,
                    borderRadius: BorderRadius.all(Radius.circular(19.0)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(38),
                        spreadRadius: -4,
                        blurRadius: 3,
                        offset: Offset(0, 3),
                      ),
                      BoxShadow(
                        color: Colors.black.withAlpha(38),
                        blurRadius: 1,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(12.0, 2.0, 12.0, 2.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        currentPosition
                            ? widget.onIconPath != null
                                ? SvgPicture.asset(
                                  widget.onIconPath!,
                                  colorFilter: ColorFilter.mode(
                                    widget.onIconColor,
                                    BlendMode.srcIn,
                                  ),
                                )
                                : Container()
                            : widget.offIconPath != null
                            ? SvgPicture.asset(
                              widget.offIconPath!,
                              colorFilter: ColorFilter.mode(
                                widget.offIconColor,
                                BlendMode.srcIn,
                              ),
                            )
                            : Container(),
                        Text(
                          switchText,
                          style: TextStyle(
                            color:
                                currentPosition
                                    ? widget.onTextColor
                                    : widget.offTextColor,
                            fontSize: widget.fontSize,
                            fontWeight: widget.fontWeight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
