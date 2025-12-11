import 'package:flutter/material.dart';

class Task3Color extends StatefulWidget {
  const Task3Color({super.key});

  @override
  State<Task3Color> createState() => _Task3ColorState();
}

class _Task3ColorState extends State<Task3Color> {
  Color _buttonColor = Colors.grey;

  String _buttonText = 'Очікування...';

  void _updateColor(String text) {
    int? value = int.tryParse(text);

    setState(() {
      if (value == null) {
        _buttonColor = Colors.grey;
        _buttonText = 'Введіть число';
      } else if (value < 30) {
        // Менше 30
        _buttonColor = Colors.redAccent;
        _buttonText = 'Менше 30 (Червоний)';
      } else if (value >= 30 && value <= 70) {
        // Від 30 до 70
        _buttonColor = Colors.amber;
        _buttonText = '30-70 (Жовтий)';
      } else {
        // 71 і більше
        _buttonColor = Colors.green;
        _buttonText = 'Більше 70 (Зелений)';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('3. Колір від числа'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Введіть число, щоб змінити колір кнопки:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 15),

            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Ваше число',
                prefixIcon: Icon(Icons.palette),
              ),
              onChanged: (text) {
                _updateColor(text);
              },
            ),

            const SizedBox(height: 50),

            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _buttonColor,
                  foregroundColor: Colors.white,
                  elevation: 5,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Поточний колір: $_buttonText')),
                  );
                },
                child: Text(
                  _buttonText,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
