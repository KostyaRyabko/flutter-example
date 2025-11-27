import 'package:flutter/material.dart';
import 'package:toast/constants/constants.dart';
import 'package:toast/style/color_constants.dart';

class HeightScrollPicker extends StatefulWidget {
  final double itemExtent;
  final MainAxisAlignment alighnment;
  final Function(String) onSelectedItemChanged;
  const HeightScrollPicker({
    super.key,
    required this.itemExtent,
    required this.onSelectedItemChanged,
    this.alighnment = MainAxisAlignment.center,
  });
  @override
  State<HeightScrollPicker> createState() => _HeightScrollPickerState();
}

class _HeightScrollPickerState extends State<HeightScrollPicker> {
   int _selectedIndex = 0;

  final _items = [
    '1m63   4"8',
    '1m64   4"9',
    '1m65   5"0',
    '1m66   5"1',
    '1m67   5"2',
    '1m68   5"3',
    '1m69   5"4',
    '1m70   5"5',
    '1m71   5"6',
    '1m72   5"7',
    '1m73   5"8',
    '1m74   5"9',
    '1m75   6"0',
    '1m76   6"6',
    '1m77   6"7',
    '1m78   6"8',
    '1m79   6"9',
  ];

  TextStyle _getStyle(int currentIndex, int selectedIndex) {
    TextStyle textStyle = TextStyle(
      fontFamily: Constants.sanFranciscoFontFamily,
      fontSize: 24.0,
      fontWeight: FontWeight.w400,
      color: ColorConstants.mainTextColor,
    );
    if (currentIndex == selectedIndex - 1) {
      textStyle = TextStyle(
        fontFamily: Constants.sanFranciscoFontFamily,
        fontSize: 18.0,
        fontWeight: FontWeight.w400,
        color: ColorConstants.secondaryTextColor,
      );
    }
    if (currentIndex == selectedIndex - 2) {
      textStyle = TextStyle(
        fontFamily: Constants.sanFranciscoFontFamily,
        fontSize: 14.0,
        fontWeight: FontWeight.w400,
        color: ColorConstants.iconDisableColor,
      );
    }
    if (currentIndex == selectedIndex - 3) {
      textStyle = TextStyle(
        fontFamily: Constants.sanFranciscoFontFamily,
        fontSize: 12.0,
        fontWeight: FontWeight.w400,
        color: ColorConstants.textTertiaryColor,
      );
    }
    if (currentIndex == selectedIndex - 4) {
      textStyle = TextStyle(
        fontFamily: Constants.sanFranciscoFontFamily,
        fontSize: 12.0,
        fontWeight: FontWeight.w400,
        color: ColorConstants.textTertiaryColor,
      );
    }

    if (currentIndex == selectedIndex + 1) {
      textStyle = TextStyle(
        fontFamily: Constants.sanFranciscoFontFamily,
        fontSize: 18.0,
        fontWeight: FontWeight.w400,
        color: ColorConstants.secondaryTextColor,
      );
    }
    if (currentIndex == selectedIndex + 2) {
      textStyle = TextStyle(
        fontFamily: Constants.sanFranciscoFontFamily,
        fontSize: 14.0,
        fontWeight: FontWeight.w400,
        color: ColorConstants.iconDisableColor,
      );
    }
    if (currentIndex == selectedIndex + 3) {
      textStyle = TextStyle(
        fontFamily: Constants.sanFranciscoFontFamily,
        fontSize: 12.0,
        fontWeight: FontWeight.w400,
        color: ColorConstants.textTertiaryColor,
      );
    }
    if (currentIndex == selectedIndex + 4) {
      textStyle = TextStyle(
        fontFamily: Constants.sanFranciscoFontFamily,
        fontSize: 12.0,
        fontWeight: FontWeight.w400,
        color: ColorConstants.textTertiaryColor,
      );
    }
    return textStyle;
  }

  Widget _selector() {
    return ListWheelScrollView(
      perspective: 0.000000001,
      itemExtent: widget.itemExtent,
      physics: const FixedExtentScrollPhysics(),
      onSelectedItemChanged: (item) {
        widget.onSelectedItemChanged(_items[item].toString());
        setState(() {
          _selectedIndex = item;
        });
      },
      children: List<Widget>.generate(_items.length, (int index) {
        return Row(
          mainAxisAlignment: widget.alighnment,
          children: [
            Text(
              _items[index].toString(),
              style: _getStyle(index, _selectedIndex),
            ),
          ],
        );
      }),
    );
  }


  @override
  Widget build(BuildContext context) {
  return Row(children: [Expanded(child: _selector())]);
  }
}
