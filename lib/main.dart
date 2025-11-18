import 'package:flutter/material.dart';
import 'home.dart';
import 'loading.dart';
import 'loading.dart';
void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Loading(),
      debugShowCheckedModeBanner: false,
      routes: {
        "/home": (context) => Home(),
        "/loading": (context) => Loading(),
      },
    );
  }
}
