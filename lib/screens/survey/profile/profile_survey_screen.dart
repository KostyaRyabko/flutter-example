import 'package:flutter/material.dart';
import 'package:toast/screens/survey/profile/about_survey_screen.dart';
import 'package:toast/screens/survey/profile/education_survey_screen.dart';
import 'package:toast/screens/survey/profile/excites_survey_screen.dart';
import 'package:toast/screens/survey/profile/height_survey_screen.dart';
import 'package:toast/screens/survey/profile/languages_survey_screen.dart';
import 'package:toast/screens/survey/profile/living_survey_screen.dart';
import 'package:toast/screens/survey/profile/occupation_survey_screen.dart';
import 'package:toast/screens/survey/profile/prompt_survey_screen.dart';
import 'package:toast/screens/survey/profile/religion_survey_screen.dart';
import 'package:toast/screens/survey/profile/upload_images_screen.dart';

class ProfileSurveyScreen extends StatefulWidget {
  const ProfileSurveyScreen({super.key});

  @override
  State<ProfileSurveyScreen> createState() => _ProfileSurveyScreenState();
}

class _ProfileSurveyScreenState extends State<ProfileSurveyScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  int maxSteps = 10;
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
          UploadImagesScreen(tabController: tabController),
          ExcitesSurveyScreen(tabController: tabController),
          AboutSurveyScreen(tabController: tabController),
          LanguagesSurveyScreen(tabController: tabController),
          HeightSurveyScreen(tabController: tabController),
          EducationSurveyScreen(tabController: tabController),
          OccupationSurveyScreen(tabController: tabController),
          LivingSurveyScreen(tabController: tabController),
          ReligionSurveyScreen(tabController: tabController),
          PromptSurveyScreen(tabController: tabController),
        ],
      ),
    );
  }
}
