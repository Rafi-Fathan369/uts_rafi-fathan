import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ThemeData.dark();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTS Flutter',
      theme: dark.copyWith(
        colorScheme: dark.colorScheme.copyWith(
          primary: Colors.tealAccent[200],
          secondary: Colors.teal[300],
        ),
        scaffoldBackgroundColor: Colors.grey[900],
      ),
      home: const HomePage(), 
    );
  }
}
