import 'package:buurtwerf_project/choose_method.dart';
import 'package:flutter/material.dart';
import 'voice_command.dart';


void main() {
  runApp(const MyApp());
}
const Color darkGreen = Color(0xFF016A1A);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buurtwerf app',
      theme: ThemeData(
        fontFamily: 'Figtree',
        useMaterial3: true,
      ),
      home: chooseInputMethod(),
    );
  }
}
