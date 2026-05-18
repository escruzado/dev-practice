import 'package:dice_roller/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dice Roller',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: HomeScreen(
        colors: [
          Color.fromARGB(255, 63, 9, 105),
          Color.fromARGB(255, 29, 1, 51),
        ],
      ),
    );
  }
}
