import 'package:flutter/material.dart';
import 'package:toast/screens/survey/register/survey_age_screen.dart';
import 'package:toast/screens/survey/register/survey_gender_screen.dart';
import 'package:toast/screens/survey/register/survey_name_screen.dart';
import 'package:toast/screens/survey/register/survey_relationship_screen.dart';
import 'package:toast/screens/survey/register/survey_upload_avatar_screen.dart';

class RegisterSurveyScreen extends StatefulWidget {
  const RegisterSurveyScreen({super.key});

  @override
  State<RegisterSurveyScreen> createState() => _RegisterSurveyScreenState();
}

class _RegisterSurveyScreenState extends State<RegisterSurveyScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  int maxSteps = 5;
  @override
  void initState() {
    tabController = TabController(length: maxSteps, vsync: this);
    tabController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TabBarView(
        controller: tabController,
        children: [
          SurveyAgeScreen(tabController: tabController),
          SurveyNameScreen(tabController: tabController),
          SurveyGenderScreen(tabController: tabController),
          SurveyRelationshipScreen(tabController: tabController),
          SurveyUploadAvatarScreen(tabController: tabController),
        ],
      ),
    );
  }
}
