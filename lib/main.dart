import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/views/home_page.dart';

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

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initColors();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Industry Project',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
