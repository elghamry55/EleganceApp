import 'package:app1/feature/home/data/data.dart';
import 'package:app1/feature/home/view/screen/HomeScreen.dart';
import 'package:app1/feature/home/view/screen/Splashhome.dart';
import 'package:app1/feature/home/view/screen/StartHome.dart';
import 'package:app1/feature/home/view/screen/pages.dart';
import 'package:flutter/material.dart';

void main() {
  getData();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Splashhome());
  }
}
