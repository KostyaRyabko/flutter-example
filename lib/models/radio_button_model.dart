import 'package:flutter/material.dart';

class RadioButtonModel {
  String name;
  bool isChecked;
  Widget? iconWidget;
  RadioButtonModel(this.name, {this.isChecked = false, this.iconWidget});
}
