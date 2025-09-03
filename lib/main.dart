import 'package:flutter/material.dart';
import 'package:app_metro/metro_home_page.dart';

void main() {
  runApp(const MetroApp());
}

class MetroApp extends StatelessWidget {
  const MetroApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Cairo Metro',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue),
    home: MetroHomePage(),
  );
}
