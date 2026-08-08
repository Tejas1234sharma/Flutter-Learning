import 'package:flutter/material.dart';
import 'package:todo/controller/task_controller.dart';
import 'package:todo/view/home_screen.dart';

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
      home: Home(
        controller: TaskController(),
      ),
    );
  }
}

