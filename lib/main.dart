// main.dart
import 'package:flutter/material.dart';
import 'package:tinggit/utils/log_setup.dart';
import 'package:tinggit/screens/loginscreen.dart';
import 'package:json_dynamic_widget/json_dynamic_widget.dart';
void main() {
  // Set up logging
  setupLogging();

  // Run the app
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.white,
      ),
      home: const LoginScreen(),
    );
  }
}



