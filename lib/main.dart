import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String expression = '';
  String result = '';

  void onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        expression = '';
        result = '';
        return;
      }

      if (value == '⌫') {
        if (expression.isNotEmpty) {
          if (expression.endsWith(' ')) {
            expression = expression.substring(0, expression.length - 3);
          } else {
            expression = expression.substring(0, expression.length - 1);
          }
          result = _evaluate(expression);
        }
        return;
      }

      if (value == '=') {
        if (expression.endsWith(' ')) {
          expression = expression.substring(0, expression.length - 3);
        }
        expression = _evaluate(expression);
        result = '';
        return;
      }

      if (value == '.') {
        String last = _getLastNumber(expression);
        if (!last.contains('.')) {
          expression += value;
          result = _evaluate(expression);
        }
        return;
      }

      if (_isOperator(value)) {
        if (expression.isEmpty) {
          if (value == '-') {
            expression = '-';
          }
          return;
        }
        if (expression.endsWith(' ')) {
          expression = expression.substring(0, expression.length - 3) + ' $value ';
        } else {
          expression += ' $value ';
        }
        result = _evaluate(expression);
        return;
      }

      expression += value;
      result = _evaluate(expression);
    });
  }

  String _getLastNumber(String exp) {
    if (exp.isEmpty) return '';
    final splitValues = exp.split(RegExp(r'[+\-*/]'));
    return splitValues.last.trim();
  }

  bool _isOperator(String operator) {
    return ['+', '-', '*', '/'].contains(operator);
  }

  String _evaluate(String exp) {
    try {
      final tokens = exp.split(' ');
      if (tokens.isEmpty || tokens[0].isEmpty) return '';

      double output = double.parse(tokens[0]);

      for (int i = 1; i < tokens.length - 1; i += 2) {
        String operator = tokens[i];
        double number = double.parse(tokens[i + 1]);

        switch (operator) {
          case '+':
            output += number;
            break;
          case '-':
            output -= number;
            break;
          case '*':
            output *= number;
            break;
          case '/':
            if (number == 0) return 'Error';
            output /= number;
            break;
        }
      }

      if (output % 1 == 0) return output.toInt().toString();
      return output.toString();
    } catch (e) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttons = [
      ['7', '8', '9', '+'],
      ['4', '5', '6', '-'],
      ['1', '2', '3', '*'],
      ['0', '.', '=', '/'],
      ['C', '⌫'],
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(expression,
                      style: const TextStyle(color: Colors.white70, fontSize: 28)),
                  const SizedBox(height: 12),
                  Text(result,
                      style: const TextStyle(color: Colors.greenAccent, fontSize: 36)),
                ],
              ),
            ),
            Column(
              children: buttons.map((row) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: row.map((btn) {
                    Color bgColor;
                    if (btn == 'C') {
                      bgColor = Colors.redAccent;
                    } else if (btn == '⌫') {
                      bgColor = Colors.orangeAccent;
                    } else if (_isOperator(btn) || btn == '=') {
                      bgColor = Colors.blueAccent;
                    } else {
                      bgColor = Colors.grey[850]!;
                    }

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(50),
                        onTap: () => onButtonPressed(btn),
                        splashColor: Colors.white24,
                        child: Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: bgColor,
                            shape: BoxShape.circle,
                            boxShadow: const [
                              BoxShadow(
                                  color: Colors.black45,
                                  offset: Offset(2, 2),
                                  blurRadius: 4)
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            btn,
                            style: const TextStyle(
                                fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
