import 'package:flutter/material.dart';

class Task2Percent extends StatefulWidget {
  const Task2Percent({super.key});

  @override
  State<Task2Percent> createState() => _Task2PercentState();
}

class _Task2PercentState extends State<Task2Percent> {
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _percentController = TextEditingController();

  String _resultText = '';

  // Функція розрахунку
  void _calculateResult() {
    double? number = double.tryParse(_numberController.text);
    double? percent = double.tryParse(_percentController.text);

    if (number != null && percent != null) {
      double result = number - (number * percent / 100);

      setState(() {
        _resultText = 'Результат: ${result.toStringAsFixed(2)}';
      });
    } else {
      setState(() {
        _resultText = 'Будь ласка, введіть коректні числа';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('2. Віднімання відсотка'),
        backgroundColor: Colors.redAccent,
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
                labelText: 'Введіть число (напр. 800)',
                prefixIcon: Icon(Icons.monetization_on),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _percentController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Відсоток (напр. 15)',
                suffixText: '%',
                prefixIcon: Icon(Icons.percent),
              ),
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity, // Кнопка на всю ширину
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                ),
                onPressed: _calculateResult,
                child: const Text('Порахувати', style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              _resultText,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
