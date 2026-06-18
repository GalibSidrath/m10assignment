import 'package:flutter/material.dart';
import 'package:m10assignment/home_screen.dart';

class M10Ass extends StatelessWidget {
  const M10Ass({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
    );
  }
}
