import 'package:flutter/material.dart';

class Task4Binary extends StatefulWidget {
  const Task4Binary({super.key});

  @override
  State<Task4Binary> createState() => _Task4BinaryState();
}

class _Task4BinaryState extends State<Task4Binary> {
  final TextEditingController _numberController = TextEditingController();

  String _resultText = '';

  void _convertBinary() {
    String input = _numberController.text;

    if (input.isEmpty) {
      setState(() => _resultText = 'Введіть код');
      return;
    }

    try {
      int decimalValue = int.parse(input, radix: 2);

      setState(() {
        _resultText = 'Десяткове число: $decimalValue';
      });
    } catch (e) {
      setState(() {
        _resultText = 'Помилка! Вводьте тільки 0 та 1';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('4. Десяткове у двійкове'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _numberController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Введіть ціле число',
                prefixIcon: Icon(Icons.numbers),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _convertBinary,
              child: const Text('Конвертувати у двійкове'),
            ),
            const SizedBox(height: 20),
            Text(_resultText, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
