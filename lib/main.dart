import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; // <--- This looks for the file in the screens folder

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Codeblooded',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: false, // Keeps the colors consistent
      ),
      home: HomeScreen(), // Now it should turn green (found!)
    );
  }
}