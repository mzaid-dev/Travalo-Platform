import 'package:flutter/material.dart';
import 'package:travalo/app/app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travalo',
      home: const Travalo(),
    );
  }
}
