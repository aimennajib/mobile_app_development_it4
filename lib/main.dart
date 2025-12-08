import 'package:flutter/material.dart';
import 'package:mobile_app_development_it4/home_work1.dart';
import 'package:mobile_app_development_it4/list_view.dart';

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
      home: CustomListView(),
    );
  }
}
