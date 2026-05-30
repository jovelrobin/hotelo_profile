import 'package:flutter/material.dart';
import 'package:other/Screens/BottomSheet.dart';
import 'package:other/Screens/GoodDay.dart';
import 'package:other/Screens/HomeScreen.dart';
import 'package:other/Screens/MainScreen.dart';
import 'package:other/Screens/MyOrder.dart';
import 'package:other/Screens/MyWidgets.dart';
import 'package:other/Screens/Profile.dart';
import 'package:other/Screens/Settings.dart';
import 'package:other/Screens/SplashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProfilePage(),
    );
  }
}