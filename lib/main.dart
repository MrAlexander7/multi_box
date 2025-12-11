import 'package:flutter/material.dart';

import 'task1_reverse.dart';
import 'task2.dart';
import 'task3.dart';
import 'task4.dart';
import 'task5.dart';
import 'task6.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const MenuScreen(),
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  final List<Map<String, dynamic>> tasks = const [
    {
      'title': 'Завдання 1',
      'color': Colors.blueAccent,
      'icon': Icons.calculate,
    },
    {'title': 'Завдання 2', 'color': Colors.redAccent, 'icon': Icons.timer},
    {'title': 'Завдання 3', 'color': Colors.green, 'icon': Icons.palette},
    {'title': 'Завдання 4', 'color': Colors.orange, 'icon': Icons.music_note},
    {'title': 'Завдання 5', 'color': Colors.purple, 'icon': Icons.text_fields},
    {'title': 'Завдання 6', 'color': Colors.teal, 'icon': Icons.gamepad},
  ];

  void _openTask(BuildContext context, int index) {
    Widget screen;

    switch (index) {
      case 0:
        screen = const Task1Reverse();
        break;
      case 1:
        screen = const Task2Percent();
        break;
      case 2:
        screen = const Task3Color();
        break;
      case 3:
        screen = const Task4Binary();
        break;
      case 4:
        screen = const Task5CheckBox();
        break;
      case 5:
        screen = const Task6Counter();
        break;
      default:
        screen = const Scaffold(body: Center(child: Text('Помилка')));
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Задачник'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: tasks.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, index) {
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: tasks[index]['color'],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () => _openTask(context, index),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(tasks[index]['icon'], size: 36),
                  const SizedBox(height: 8),
                  Text(tasks[index]['title']),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
