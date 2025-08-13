import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pauliverein/controller/demo_controller.dart';
import 'package:pauliverein/locations_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      color: Colors.white,
      title: 'Ballsport Verein',
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        scaffoldBackgroundColor: Colors.white,
      ),
      debugShowCheckedModeBanner: false,
      initialBinding: DemoBinding(),
      home: const LocationsPage(),
    );
  }
}
