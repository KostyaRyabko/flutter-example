import 'package:flutter/material.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/pop_close_button.dart';

class MainDialog extends StatefulWidget {
  final Widget content;
  final bool isCloseButton;
  final String? positiveButtonTitle;
  final String? negativeButtonTitle;
  final VoidCallback? onPressedPositiveButton;
  final VoidCallback? onPressedNegativeButton;

  const MainDialog({
    super.key,
    required this.content,
    this.positiveButtonTitle,
    this.negativeButtonTitle,
    this.onPressedPositiveButton,
    this.onPressedNegativeButton,
    this.isCloseButton = true,
  });

  @override
  State<MainDialog> createState() => _MainDialogState();
}

class _MainDialogState extends State<MainDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20.0)),
      ),
      backgroundColor: Colors.white,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.isCloseButton) Row(children: [PopCloseButton()]),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              spacing: 20.0,
              mainAxisSize: MainAxisSize.min,
              children: [
                widget.content,
                widget.positiveButtonTitle != null
                    ? MainButton(
                      title: widget.positiveButtonTitle!,
                      onPressedButton: widget.onPressedPositiveButton,
                    )
                    : Container(),

                widget.negativeButtonTitle != null
                    ? MainButton(
                      title: widget.negativeButtonTitle!,
                      onPressedButton: widget.onPressedNegativeButton,
                      type: ButtonType.outlineButton,
                    )
                    : Container(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
