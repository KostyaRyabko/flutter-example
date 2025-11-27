import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/auth/opt_screen.dart';
import 'package:toast/screens/auth/phone_number_screen.dart';
import 'package:toast/screens/auth/signup_screen.dart';
import 'package:toast/screens/home/home_onboard.dart';
import 'package:toast/screens/home/user_profile.dart';
import 'package:toast/screens/main_screen.dart';
import 'package:toast/screens/intro/intro_one_screen.dart';
import 'package:toast/screens/intro/intro_three_screen.dart';
import 'package:toast/screens/room/call_screen.dart';
import 'package:toast/screens/room/chat_screen.dart';
import 'package:toast/screens/room/connected_screen.dart';
import 'package:toast/screens/room/new_user_onboard.dart';
import 'package:toast/screens/room/user_like_you.dart';
import 'package:toast/screens/splash_screen.dart';
import 'package:toast/screens/intro/intro_two_screen.dart';
import 'package:toast/screens/survey/profile/congratulation_survey_screen.dart';
import 'package:toast/screens/survey/profile/profile_survey_screen.dart';
import 'package:toast/screens/survey/register/register_survey_screen.dart';
import 'package:toast/screens/survey/register/verify_survey_screen.dart';

class AppRouter {
  final GlobalKey<NavigatorState>? navigatorKey;
  AppRouter({required this.navigatorKey});

  late final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: Routes.call.path,
    // initialLocation: Routes.splash.path,
    // initialLocation:
    //     '${Routes.surveyRegister.path}/${Routes.surveyVerify.path}',
    routes: [
      GoRoute(
        path: Routes.splash.path,
        name: Routes.splash.name,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.introOne.path,
        name: Routes.introOne.name,
        builder: (context, state) => const IntroOneScreen(),
        routes: [
          GoRoute(
            path: Routes.introTwo.path,
            name: Routes.introTwo.name,
            builder: (context, state) => const IntroTwoScreen(),
            routes: [
              GoRoute(
                path: Routes.introThree.path,
                name: Routes.introThree.name,
                builder: (context, state) => const IntroThreeScreen(),
              ),
            ],
          ),
        ],
      ),

      GoRoute(
        path: Routes.signup.path,
        name: Routes.signup.name,
        builder: (context, state) => const SignupScreen(),
        routes: [
          GoRoute(
            path: Routes.phoneNumber.path,
            name: Routes.phoneNumber.name,
            builder: (context, state) => const PhoneNumberScreen(),
            routes: [
              GoRoute(
                path: Routes.opt.path,
                name: Routes.opt.name,
                builder: (context, state) => const OptScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: Routes.surveyRegister.path,
        name: Routes.surveyRegister.name,
        builder: (context, state) => const RegisterSurveyScreen(),
        routes: [
          GoRoute(
            path: Routes.surveyVerify.path,
            name: Routes.surveyVerify.name,
            builder: (context, state) => const VerifySurveyScreen(),
          ),
        ],
      ),
      GoRoute(
        path: Routes.surveyProfile.path,
        name: Routes.surveyProfile.name,
        builder: (context, state) => const ProfileSurveyScreen(),
        routes: [
          GoRoute(
            path: Routes.surveyCongratulation.path,
            name: Routes.surveyCongratulation.name,
            builder: (context, state) => const CongratulationSurveyScreen(),
          ),
        ],
      ),
      GoRoute(
        path: Routes.home.path,
        name: Routes.home.name,
        builder: (context, state) => const MainScreen(),
        routes: [
          GoRoute(
            path: Routes.userLikeYou.path,
            name: Routes.userLikeYou.name,
            builder: (context, state) => const UserLikeYou(),
          ),
          GoRoute(
            path: Routes.userProfile.path,
            name: Routes.userProfile.name,
            builder: (context, state) => const UserProfile(),
          ),
        ],
      ),
      GoRoute(
        path: Routes.newUserOnboard.path,
        name: Routes.newUserOnboard.name,
        builder: (context, state) => const NewUserOnboard(),
      ),
      GoRoute(
        path: Routes.homeOnboard.path,
        name: Routes.homeOnboard.name,
        builder: (context, state) => const HomeOnboard(),
      ),
      GoRoute(
        path: Routes.call.path,
        name: Routes.call.name,
        builder: (context, state) => const CallScreen(),
        routes: [
          GoRoute(
            path: Routes.connected.path,
            name: Routes.connected.name,
            builder: (context, state) => const ConnectedScreen(),
          ),
        ],
      ),
      GoRoute(
        path: Routes.chat.path,
        name: Routes.chat.name,
        builder: (context, state) => const ChatScreen(),
      ),
      // GoRoute(
      //   path: Routes.login.path,
      //   name: Routes.login.name,
      //   builder: (context, state) => const LoginScreen(),
      // ),
    ],

    redirect: (context, state) {
      return;
    },
  );
}
