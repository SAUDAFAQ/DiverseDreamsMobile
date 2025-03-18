
import 'package:diverse_dream/presentation/home_screen/home_screen.dart';
import 'package:diverse_dream/presentation/printed_screen_step/printed_screen_step.dart';
import 'package:diverse_dream/presentation/splash_screen/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: HomeScreen(),
    );
  }
}


