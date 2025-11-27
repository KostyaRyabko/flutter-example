import 'package:flutter/material.dart';
import 'package:toast/models/radio_button_model.dart';
import 'package:toast/style/color_constants.dart';

class IconRadioButtons extends StatefulWidget {
  final List<RadioButtonModel> items;
  final bool isMultiSelect;
  final int columns;
  final Color? itemBackgroundColor;
  final Function(List<RadioButtonModel>) onResult;
  const IconRadioButtons({
    super.key,
    required this.items,
    required this.onResult,
    this.isMultiSelect = false,
    this.itemBackgroundColor,
    this.columns = 3,
  });

  @override
  State<IconRadioButtons> createState() => _IconRadioButtonsState();
}

class _IconRadioButtonsState extends State<IconRadioButtons> {
  List<RadioButtonModel> result = [];

  _checkBoxAction(int index) {
    setState(() {
      widget.items[index].isChecked = !widget.items[index].isChecked;
    });
    if (widget.items[index].isChecked) {
      result.add(widget.items[index]);

      widget.onResult(result);
    } else {
      result.remove(widget.items[index]);
      widget.onResult(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Padding(
          padding: EdgeInsets.only(top: 20.0),
          child: GridView.builder(
            itemCount: widget.items.length,
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 10.0,
              crossAxisSpacing: 10.0,
              childAspectRatio: 0.89,
              crossAxisCount: widget.columns,
            ),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  if (widget.items[index].isChecked) {
                    _checkBoxAction(index);
                  } else {
                    if (widget.isMultiSelect) {
                      _checkBoxAction(index);
                    } else {
                      if (result.length == 1) return;
                      _checkBoxAction(index);
                    }
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: widget.itemBackgroundColor ?? Colors.white,
                    borderRadius: BorderRadius.circular(16.0),
                    border:
                        widget.items[index].isChecked
                            ? Border.all(
                              width: 1.0,
                              color: ColorConstants.iconTertiaryColor,
                            )
                            : null,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned.fill(
                        child: Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.only(top:8.0, right: 8.0),
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color:
                                    widget.items[index].isChecked
                                        ? ColorConstants.customCheckBoxFillColor
                                        : Colors.transparent,
                                shape: BoxShape.circle,
                                border:
                                    !widget.items[index].isChecked
                                        ? Border.all(
                                          color: ColorConstants.iconMainColor,
                                          width: 1,
                                        )
                                        : null,
                              ),
                              child:
                                  widget.items[index].isChecked
                                      ? Icon(
                                        Icons.check,
                                        size: 12.0,
                                        color: Colors.white,
                                      )
                                      : null,
                            ),
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                      widget.items[index].iconWidget!,
                          Text(
                            widget.items[index].name,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: ColorConstants.mainTextColor,
                              fontSize: 16.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
