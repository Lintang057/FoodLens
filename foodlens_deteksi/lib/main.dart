import 'package:flutter/material.dart';
import 'pages/cover_page.dart';

void main() {
  runApp(const FoodLensApp());
}

class FoodLensApp extends StatelessWidget {
  const FoodLensApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FoodLens',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const CoverPage(),
    );
  }
}