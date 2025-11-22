import 'package:flutter/material.dart';
import 'features/hello/presentation/hello_page.dart';
import 'features/battery/presentation/battery_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clean Pigeon App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HelloPage(),
      routes: {
        '/battery': (context) => const BatteryPage(),
      },
    );
  }
}
