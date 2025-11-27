import 'package:flutter/material.dart';
import 'package:toast/style/color_constants.dart';

class ProgressBar extends StatefulWidget {
  final int currentIndex;
  final int maxSteps;
  const ProgressBar({super.key, this.currentIndex = 0, this.maxSteps = 5});

  @override
  State<ProgressBar> createState() => _ProgressBarState();
}

class _ProgressBarState extends State<ProgressBar> {
  final int _progressDashSpace = 4;
  List<Widget> _getListings(BoxConstraints constraints) {
    List<Widget> listings = [];
    for (var i = 0; i < widget.maxSteps; i++) {
      listings.add(
        Container(
          width: (constraints.maxWidth / widget.maxSteps)  - _progressDashSpace,
          height: 4.0,
          decoration: BoxDecoration(
            color:
                widget.currentIndex > i
                    ? ColorConstants.iconTertiaryColor
                    : ColorConstants.backgroundInfoOrangeColor,
            borderRadius: BorderRadius.all(Radius.circular(14.0)),
          ),
          child: Text('-'),
        ),
      );
    }
    return listings;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _getListings(constraints),
            );
          },
        ),
      ),
    );
  }
}
