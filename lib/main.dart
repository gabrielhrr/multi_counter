import 'package:flutter/material.dart';
import 'package:multi_counter/pages/counter_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador PDF',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
