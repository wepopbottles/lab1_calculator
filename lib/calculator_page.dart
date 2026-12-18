import 'package:flutter/material.dart';

import 'state/calculator_state.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  static const buttons = [
    CalculatorKey.clear,
    CalculatorKey.factorial,
    CalculatorKey.cosine,
    CalculatorKey.sine,
    CalculatorKey.divide,
    CalculatorKey.seven,
    CalculatorKey.eight,
    CalculatorKey.nine,
    CalculatorKey.multiply,
    CalculatorKey.four,
    CalculatorKey.five,
    CalculatorKey.six,
    CalculatorKey.subtract,
    CalculatorKey.one,
    CalculatorKey.two,
    CalculatorKey.three,
    CalculatorKey.add,
    CalculatorKey.zero,
    CalculatorKey.decimal,
    CalculatorKey.backspace,
    CalculatorKey.equals,
  ];

  static const operators = {
    CalculatorKey.divide,
    CalculatorKey.multiply,
    CalculatorKey.subtract,
    CalculatorKey.add,
    CalculatorKey.equals,
  };
  static const functionButtons = {
    CalculatorKey.clear,
    CalculatorKey.changeSign,
    CalculatorKey.cosine,
    CalculatorKey.sine,
    CalculatorKey.factorial,
  };

  final calculator = CalculatorState();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Калькулятор'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        calculator.expression,
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        calculator.display,
                        style: const TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                flex: 5,
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: buttons.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.15,
                  ),
                  itemBuilder: (context, i) {
                    final key = buttons[i];
                    final isOp = operators.contains(key);
                    final isFunc = functionButtons.contains(key);

                    return ElevatedButton(
                      onPressed: () => setState(() => calculator.press(key)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isOp
                            ? Colors.blue
                            : isFunc
                            ? Colors.blue.shade100
                            : Colors.grey.shade200,
                        foregroundColor: isOp ? Colors.white : Colors.black87,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: Text(
                        key.label,
                        style: const TextStyle(fontSize: 24),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
