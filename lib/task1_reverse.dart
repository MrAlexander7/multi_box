import 'package:flutter/material.dart';

class Task1Reverse extends StatefulWidget {
  const Task1Reverse({super.key});

  @override
  State<Task1Reverse> createState() => _Task1ReverseState();
}

class _Task1ReverseState extends State<Task1Reverse> {
  String _inputText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Завдання 1: Реверс'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Введіть текст тут',
                prefixIcon: Icon(Icons.input),
              ),
              onChanged: (text) {
                setState(() {
                  _inputText = text;
                });
              },
            ),

            const SizedBox(height: 30),

            const Text(
              'Результат:',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),

            const SizedBox(height: 10),

            Text(
              _inputText.split('').reversed.join(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
