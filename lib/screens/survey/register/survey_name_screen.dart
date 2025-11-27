import 'package:flutter/material.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/back_icon_button.dart';
import 'package:toast/screens/partials/input_text.dart';
import 'package:toast/screens/partials/main_background.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/page_title.dart';
import 'package:toast/screens/partials/progress_bar.dart';

class SurveyNameScreen extends StatefulWidget {
  final void Function(int)? onNextIndex;
  final TabController tabController;
  const SurveyNameScreen({
    super.key,
    this.onNextIndex,
    required this.tabController,
  });

  @override
  State<SurveyNameScreen> createState() => _SurveyNameScreenState();
}

class _SurveyNameScreenState extends State<SurveyNameScreen> {
  final _nameController = TextEditingController();
  String _name = '';
  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          MainBackground(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 60.0, bottom: 40.0),
                  child: Row(
                    children: [
                      InkWell(
                        child: BackIconButton(),
                        onTap: () {
                          widget.tabController.animateTo(
                            widget.tabController.index - 1,
                          );
                        },
                      ),
                      ProgressBar(
                        currentIndex: widget.tabController.index,
                        maxSteps: widget.tabController.length,
                      ),
                    ],
                  ),
                ),
                PageTitle(title: 'What’s your name?'),
                Padding(
                  padding: const EdgeInsets.only(top: 90.0),
                  child: InputText(
                    hintText: 'Enter...',
                    textAlign: TextAlign.center,
                    onChanged: (text) {
                      setState(() {
                        _name = text;
                      });
                    },
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40.0, top: 10.0),
                  child: MainButton(
                    title: 'Next',
                    type:
                        _name.trim().isEmpty
                            ? ButtonType.disableButton
                            : ButtonType.enabledButton,
                    onPressedButton:
                        _name.trim().isEmpty
                            ?null 
                            : () {
                              FocusManager.instance.primaryFocus?.unfocus();
                              widget.tabController.animateTo(
                                widget.tabController.index + 1,
                              );
                            },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
