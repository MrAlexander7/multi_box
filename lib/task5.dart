import 'package:flutter/material.dart';

class Task5CheckBox extends StatefulWidget {
  const Task5CheckBox({super.key});

  @override
  State<Task5CheckBox> createState() => _Task5CheckBoxState();
}

class _Task5CheckBoxState extends State<Task5CheckBox> {
  bool _isEven = false;
  bool _isDiv3 = false;
  bool _isDiv5 = false;

  void _checkNumber(String text) {
    int? number = int.tryParse(text);

    setState(() {
      if (number == null) {
        _isEven = false;
        _isDiv3 = false;
        _isDiv5 = false;
      } else {
        _isEven = (number % 2 == 0);
        _isDiv3 = (number % 3 == 0);
        _isDiv5 = (number % 5 == 0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('5. Логічні перевірки'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'Введіть число для перевірки:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 15),

            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Число (напр. 60)',
                prefixIcon: Icon(Icons.numbers),
              ),
              onChanged: _checkNumber,
            ),

            const SizedBox(height: 30),

            IgnorePointer(
              child: CheckboxListTile(
                title: const Text('Число парне'),
                value: _isEven,
                onChanged: (_) {}, // Пуста функція, бо керуємо програмно
                activeColor: Colors.purple, // Колір галочки
              ),
            ),

            IgnorePointer(
              child: CheckboxListTile(
                title: const Text('Ділиться на 3'),
                value: _isDiv3,
                onChanged: (_) {},
                activeColor: Colors.purple,
              ),
            ),

            IgnorePointer(
              child: CheckboxListTile(
                title: const Text('Ділиться на 5'),
                value: _isDiv5,
                onChanged: (_) {},
                activeColor: Colors.purple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
