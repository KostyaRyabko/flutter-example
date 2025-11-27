import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:toast/style/color_constants.dart';

class InputText extends StatelessWidget {
  final TextEditingController? textEditingController;
  final String? hintText;
  final String? errorText;
  final Widget? prefix;
  final Widget? suffix;
  final Color cursorColor;
  final double cursorWidth;
  final double cursorHeight;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextAlign textAlign;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final Function(dynamic) onChanged;
  const InputText({
    super.key,
    this.hintText,
    this.prefix,
    this.cursorColor = ColorConstants.inputTextEnableColor,
    this.cursorWidth = 2.0,
    this.cursorHeight = 24.0,
    this.textStyle,
    this.hintStyle,
    required this.onChanged,
    this.suffix,
    this.textEditingController,
    this.errorText,
    this.textAlign = TextAlign.start,
    this.inputFormatters,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textEditingController,
      cursorColor: cursorColor,
      cursorWidth: cursorWidth,
      cursorHeight: cursorHeight,
      textAlign: textAlign,
      autocorrect: false,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      style:
          textStyle ??
          TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
            color: ColorConstants.mainTextColor,
          ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle:
            hintStyle ??
            TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w500,
              color: ColorConstants.mainTextColor,
            ),
        prefix: prefix,
        suffix: suffix,
        errorText: errorText,
      ),
      onChanged: ((text) {
        onChanged(text);
      }),
      onTapOutside: (_) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
    );
  }
}
