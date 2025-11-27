import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/main_button.dart';

class ProfileCompleteDialog extends StatefulWidget {
  const ProfileCompleteDialog({super.key});

  @override
  State<ProfileCompleteDialog> createState() => _ProfileCompleteDialogState();
}

class _ProfileCompleteDialogState extends State<ProfileCompleteDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 20.0),
      titlePadding: EdgeInsets.zero,
      iconPadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.symmetric(horizontal: 0.0),
      // actionsPadding: EdgeInsets.zero,
      content: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Flexible(
              fit: FlexFit.tight,
              flex: 10,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.asset('assets/images/survey/survey_profile.png'),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: Text(
                        '25% of your profile is complete',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      'Only few steps to be bold first impressions by complete 100% your profile.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            MainButton(
              title: 'Next step',
              onPressedButton: () {
                context.go(Routes.surveyProfile.path);
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: MainButton(
                title: 'I\'ll do it later',
                type: ButtonType.outlineButton,
                onPressedButton: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
