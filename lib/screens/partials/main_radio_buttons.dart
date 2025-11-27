import 'package:flutter/material.dart';
import 'package:toast/helpers/grid_extend.dart';
import 'package:toast/models/radio_button_model.dart';
import 'package:toast/style/color_constants.dart';

class MainRadioButtons extends StatefulWidget {
  final List<RadioButtonModel> items;
  final bool isMultiSelect;
  final int columns;
  final Color? itemBackgroundColor;
  final Function(List<RadioButtonModel>) onResult;
  const MainRadioButtons({
    super.key,
    required this.items,
    required this.onResult,
    this.isMultiSelect = false,
    this.itemBackgroundColor,
    this.columns = 1,
  });

  @override
  State<MainRadioButtons> createState() => _MainRadioButtonsState();
}

class _MainRadioButtonsState extends State<MainRadioButtons> {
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
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                  crossAxisCount: widget.columns,
                  crossAxisSpacing: widget.columns == 2 ? 10.0 : 0,
                  mainAxisSpacing: widget.columns == 2 ? 10.0 : 20.0,
                  height: 56.0,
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
                  height: 56.0,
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
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.items[index].name,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: ColorConstants.mainTextColor,
                            fontSize: 16.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 20.0),
                        child:
                            widget.items[index].iconWidget ??
                            Container(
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
