import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:toast/mixins/app_locale.dart';
import 'package:toast/router/router.dart';
import 'package:toast/style/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(<DeviceOrientation>[
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await PhotoManager.clearFileCache();
  await FlutterLocalization.instance.ensureInitialized();
  runApp(const ToastApp());
}

class ToastApp extends StatefulWidget {
  const ToastApp({super.key});

  @override
  State<ToastApp> createState() => _ToastAppState();
}

class _ToastAppState extends State<ToastApp> {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  final FlutterLocalization _localization = FlutterLocalization.instance;

  @override
  void initState() {
    _localization.init(
      mapLocales: [
        const MapLocale('en', AppLocale.EN),
        const MapLocale('de', AppLocale.DE),
        const MapLocale('es', AppLocale.ES),
      ],
      initLanguageCode: 'en',
    );
    _localization.onTranslatedLanguage = _onTranslatedLanguage;
    super.initState();
  }

  void _onTranslatedLanguage(Locale? locale) {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    AppRouter appRouter = AppRouter(navigatorKey: navigatorKey);
    return MaterialApp.router(
      supportedLocales: _localization.supportedLocales,
      localizationsDelegates: _localization.localizationsDelegates,
      title: 'Toast',
      theme: theme,
      routerConfig: appRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
