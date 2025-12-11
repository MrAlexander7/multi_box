import 'package:flutter/material.dart';

class Task6Counter extends StatefulWidget {
  const Task6Counter({super.key});

  @override
  State<Task6Counter> createState() => _Task6CounterState();
}

class _Task6CounterState extends State<Task6Counter> {
  int _count = 1;

  String _getLabel() {
    int lastDigit = _count % 10; // Остання цифра (напр. у 21 це 1)
    int lastTwoDigits = _count % 100; // Останні дві цифри (напр. у 111 це 11)

    // Виняток для 11, 12, 13, 14 - вони завжди "днів"
    if (lastTwoDigits >= 11 && lastTwoDigits <= 14) {
      return 'днів';
    }

    if (lastDigit == 1) {
      return 'день';
    } else if (lastDigit >= 2 && lastDigit <= 4) {
      return 'дні';
    } else {
      return 'днів'; // Для 0, 5, 6, 7, 8, 9
    }
  }

  void _increment() {
    setState(() {
      _count++;
    });
  }

  void _decrement() {
    if (_count > 0) {
      setState(() {
        _count--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('6. Лічильник днів'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$_count ${_getLabel()}',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),

            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(20),
                    shape: const CircleBorder(),
                  ),
                  onPressed: _decrement,
                  child: const Text(
                    'v',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(width: 30),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(20),
                    shape: const CircleBorder(),
                  ),
                  onPressed: _increment,
                  child: const Text(
                    '^',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Text('Натискайте кнопки для зміни'),
          ],
        ),
      ),
    );
  }
}
