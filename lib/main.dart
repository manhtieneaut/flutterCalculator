import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _display = '0';
  double? _firstOperand;
  String? _operator;
  bool _isNewInput = false;

  void _reset() {
    setState(() {
      _display = '0';
      _firstOperand = null;
      _operator = null;
      _isNewInput = false;
    });
  }

  String _format(double value) {
    if (value.isInfinite || value.isNaN) {
      return 'Error';
    }
    if (value == value.truncateToDouble()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  void _inputDigit(String digit) {
    setState(() {
      if (_display == 'Error') {
        _display = '0';
      }
      if (_isNewInput) {
        _display = digit;
        _isNewInput = false;
        return;
      }
      if (_display == '0') {
        _display = digit;
      } else {
        _display += digit;
      }
    });
  }

  void _inputDecimal() {
    setState(() {
      if (_display == 'Error') {
        _display = '0';
      }
      if (_isNewInput) {
        _display = '0.';
        _isNewInput = false;
        return;
      }
      if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  void _toggleSign() {
    setState(() {
      if (_display == '0' || _display == 'Error') {
        return;
      }
      final value = -double.parse(_display);
      _display = _format(value);
    });
  }

  void _percent() {
    setState(() {
      if (_display == 'Error') {
        return;
      }
      final value = double.parse(_display) / 100;
      _display = _format(value);
      _isNewInput = false;
    });
  }

  void _calculate() {
    if (_firstOperand == null || _operator == null || _display == 'Error') {
      return;
    }

    final secondOperand = double.parse(_display);
    double result;

    switch (_operator) {
      case '+':
        result = _firstOperand! + secondOperand;
      case '-':
        result = _firstOperand! - secondOperand;
      case '×':
        result = _firstOperand! * secondOperand;
      case '÷':
        if (secondOperand == 0) {
          _display = 'Error';
          _firstOperand = null;
          _operator = null;
          _isNewInput = true;
          return;
        }
        result = _firstOperand! / secondOperand;
      default:
        return;
    }

    _display = _format(result);
    _firstOperand = result;
    _isNewInput = true;
  }

  void _setOperator(String nextOperator) {
    setState(() {
      if (_display == 'Error') {
        return;
      }

      if (_firstOperand == null) {
        _firstOperand = double.parse(_display);
      } else if (!_isNewInput) {
        _calculate();
      }

      _operator = nextOperator;
      _isNewInput = true;
    });
  }

  void _equals() {
    setState(() {
      _calculate();
      _operator = null;
    });
  }

  Widget _calcButton({
    required String label,
    required VoidCallback onTap,
    Color? backgroundColor,
    Color? foregroundColor,
    int flex = 1,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: backgroundColor ?? colorScheme.surfaceContainerHigh,
            foregroundColor: foregroundColor ?? colorScheme.onSurface,
            textStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(vertical: 22),
          ),
          onPressed: onTap,
          child: Text(label),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _display,
                    key: const Key('calculator_display'),
                    maxLines: 1,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        _calcButton(label: 'AC', onTap: _reset),
                        _calcButton(label: '+/-', onTap: _toggleSign),
                        _calcButton(label: '%', onTap: _percent),
                        _calcButton(
                          label: '÷',
                          onTap: () => _setOperator('÷'),
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        _calcButton(label: '7', onTap: () => _inputDigit('7')),
                        _calcButton(label: '8', onTap: () => _inputDigit('8')),
                        _calcButton(label: '9', onTap: () => _inputDigit('9')),
                        _calcButton(
                          label: '×',
                          onTap: () => _setOperator('×'),
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        _calcButton(label: '4', onTap: () => _inputDigit('4')),
                        _calcButton(label: '5', onTap: () => _inputDigit('5')),
                        _calcButton(label: '6', onTap: () => _inputDigit('6')),
                        _calcButton(
                          label: '-',
                          onTap: () => _setOperator('-'),
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        _calcButton(label: '1', onTap: () => _inputDigit('1')),
                        _calcButton(label: '2', onTap: () => _inputDigit('2')),
                        _calcButton(label: '3', onTap: () => _inputDigit('3')),
                        _calcButton(
                          label: '+',
                          onTap: () => _setOperator('+'),
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        _calcButton(label: '0', onTap: () => _inputDigit('0'), flex: 2),
                        _calcButton(label: '.', onTap: _inputDecimal),
                        _calcButton(
                          label: '=',
                          onTap: _equals,
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
