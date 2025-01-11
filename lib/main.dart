import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/views/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> initColors() async {
  CustomColors.setColor(CustomColor.dark, const Color.fromRGBO(1, 106, 26, 1));
  CustomColors.setColor(
      CustomColor.darkDark, const Color.fromRGBO(1, 87, 21, 1.0));
  CustomColors.setColor(
      CustomColor.appBar, const Color.fromRGBO(4, 187, 47, 1.0));
  CustomColors.setColor(
      CustomColor.appBarDark, const Color.fromRGBO(3, 138, 34, 1.0));
  await AppDelegate.getInstance().setStoredAppearance();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  initColors();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Industry Project',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        fontFamily: 'Figtree'
      ),
      home: const HomePage(),
    );
  }
}
