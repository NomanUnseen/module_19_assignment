import 'package:flutter/material.dart';
import 'package:module_19_assignment/todo_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Postman TODO App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TodoScreen(), // It will take us to the UI screen.
    );
  }
}