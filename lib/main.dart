import 'package:flutter/material.dart';
import 'package:movie/view/detailscreen.dart';
import 'package:movie/view/download_screen.dart';
import 'package:movie/view/home_page.dart';
import 'package:movie/view/homescreen.dart';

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
