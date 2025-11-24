import 'package:demo_sqlite/screen/main_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
// import 'package:uangkoo/screen/home_page.dart';
// import 'package:uangkoo/screen/main_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: HomePage(), theme: ThemeData(primarySwatch: Colors.green));
  }
}
