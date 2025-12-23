import 'package:flutter/material.dart';
import 'logic/function_calculator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final FunctionCalculator calculator = FunctionCalculator();

  int _counter = 0;     // x
  double? _result;     // y

  void _incrementCounter() {
    setState(() {
      _counter += 6; // 🔹 КРОК ЛІЧИЛЬНИКА = 6
      _result = calculator.calculate(_counter.toDouble());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AV-33: Ivan's last Flutter App"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.electric_car,
              size: 80,
            ),
            const SizedBox(height: 20),
            Text(
              'Counter value: $_counter',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 10),
            if (_result != null)
              Text(
                'y = x³ - 15 = $_result',
                style: const TextStyle(fontSize: 20),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _incrementCounter,
              child: const Text('Increment by 6'),
            ),
          ],
        ),
      ),
    );
  }
}
