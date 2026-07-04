import 'package:flutter/material.dart';
import 'HomeScreen.dart';

void main() {
  runApp(const JournalApp());
}

class JournalApp extends StatelessWidget {
  const JournalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Journal App',
      home: const HomeScreen(),
    );
  }
}

class Journal {
  String title;
  String description;
  DateTime date;

  Journal({
    required this.title,
    required this.description,
    required this.date,
  });
}