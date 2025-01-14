import 'package:components_toolbox/components_toolbox.dart';
import 'package:components_toolbox/utils/app_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:industry_project/views/home_page.dart';
import 'package:industry_project/views/web/web_home_page.dart';

import 'firebase_options.dart';

Future<void> initColors() async {
  /// Set the color for the theme of the app (dark and light)
  CustomColors.setColor(CustomColor.dark, const Color.fromRGBO(0, 107, 27, 1));
  CustomColors.setColor(
      CustomColor.darkDark, const Color.fromRGBO(1, 87, 21, 1.0));
  CustomColors.setColor(CustomColor.appBar, const Color(0xFF78B68C));
  CustomColors.setColor(
      CustomColor.appBarDark, const Color.fromRGBO(3, 138, 34, 1.0));
  CustomColors.setColor(
      CustomColor.light, const Color.fromRGBO(26, 134, 63, 0.51));
  CustomColors.setColor(
      CustomColor.lightDark, const Color.fromRGBO(3, 138, 34, 1.0));
  await AppDelegate.getInstance().setStoredAppearance();
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  initColors();
  AppDelegate.getInstance().localesString.value =
      await AppLocalizations.getSupportedLocales([]);
  runApp(const MyApp());
}

const Color darkGreen = Color(0xFF016A1A);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Industry Project',
      supportedLocales: AppDelegate.getInstance().locale.value,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        for (var locale in supportedLocales) {
          if (deviceLocale != null &&
              deviceLocale.languageCode == locale.languageCode) {
            return deviceLocale;
          }
        }
        return supportedLocales.first;
      },
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          fontFamily: 'Figtree'),
      home: kIsWeb ? const WebHomePage() : const HomePage(),
      // home: const chooseInputMethod(), Testing Karolina
    );
  }
}
