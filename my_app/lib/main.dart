import 'package:flutter/material.dart';
import 'welcome.dart'; // Импортируем наш виджет

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Салам тиркемеси', // "Приветственное приложение"
      theme: ThemeData(
        primarySwatch: Colors.teal, // Используем Teal для акцентов
      ),
      // Наш экран приветствия будет домашней страницей
      home: const WelcomeScreen(),
    );
  }
}