import 'package:flutter/material.dart';
import 'dart:math';

class KalkulatorFragment extends StatefulWidget {
  const KalkulatorFragment({super.key});

  @override
  _KalkulatorFragmentState createState() => _KalkulatorFragmentState();
}

class _KalkulatorFragmentState extends State<KalkulatorFragment> {
  String _output = "0";
  String _currentInput = "";
  double _num1 = 0;
  double _num2 = 0;
  String _operator = "";
  bool _shouldReset = false;

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        _output = "0";
        _currentInput = "";
        _num1 = 0;
        _num2 = 0;
        _operator = "";
        _shouldReset = false;
      } else if (buttonText == "⌫") {
        if (_currentInput.isNotEmpty) {
          _currentInput = _currentInput.substring(0, _currentInput.length - 1);
          _output = _currentInput.isEmpty ? "0" : _currentInput;
        }
      } else if (buttonText == "=") {
        if (_operator.isNotEmpty && _currentInput.isNotEmpty) {
          _num2 = double.parse(_currentInput);
          switch (_operator) {
            case "+":
              _output = (_num1 + _num2).toString();
              break;
            case "-":
              _output = (_num1 - _num2).toString();
              break;
            case "×":
              _output = (_num1 * _num2).toString();
              break;
            case "÷":
              _output = _num2 != 0 ? (_num1 / _num2).toString() : "Error";
              break;
            case "x²":
              _output = (_num1 * _num1).toString();
              break;
            case "√":
              _output = _num1 >= 0 ? sqrt(_num1).toString() : "Error";
              break;
          }
          _currentInput = _output;
          _operator = "";
          _shouldReset = true;
        }
      } else if (["+", "-", "×", "÷", "x²", "√"].contains(buttonText)) {
        if (_currentInput.isNotEmpty) {
          _num1 = double.parse(_currentInput);
          _operator = buttonText;

          if (buttonText == "x²" || buttonText == "√") {
            // Operasi unary, langsung hitung
            if (buttonText == "x²") {
              _output = (_num1 * _num1).toString();
            } else {
              _output = _num1 >= 0 ? sqrt(_num1).toString() : "Error";
            }
            _currentInput = _output;
            _shouldReset = true;
          } else {
            _currentInput = "";
            _output = _operator;
          }
        }
      } else {
        if (_shouldReset) {
          _currentInput = buttonText;
          _shouldReset = false;
        } else {
          if (buttonText == "." && _currentInput.contains(".")) {
            return;
          }
          _currentInput += buttonText;
        }
        _output = _currentInput;
      }

      // Hapus .0 dari angka bulat
      if (_output.endsWith('.0')) {
        _output = _output.substring(0, _output.length - 2);
      }
    });
  }

  Widget _buildCalculatorButton(String buttonText, {Color? color, bool isWide = false}) {
    return Expanded(
      flex: isWide ? 2 : 1,
      child: Container(
        margin: const EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: () => _buttonPressed(buttonText),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[200],
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(20),
          ),
          child: Text(
            buttonText,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Display
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Text(
                _output,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
          // Buttons
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  // Row 1
                  Expanded(
                    child: Row(
                      children: [
                        _buildCalculatorButton("C", color: Colors.red),
                        _buildCalculatorButton("⌫", color: Colors.orange),
                        _buildCalculatorButton("√", color: Colors.blue),
                        _buildCalculatorButton("÷", color: Colors.blue),
                      ],
                    ),
                  ),
                  // Row 2
                  Expanded(
                    child: Row(
                      children: [
                        _buildCalculatorButton("7"),
                        _buildCalculatorButton("8"),
                        _buildCalculatorButton("9"),
                        _buildCalculatorButton("×", color: Colors.blue),
                      ],
                    ),
                  ),
                  // Row 3
                  Expanded(
                    child: Row(
                      children: [
                        _buildCalculatorButton("4"),
                        _buildCalculatorButton("5"),
                        _buildCalculatorButton("6"),
                        _buildCalculatorButton("-", color: Colors.blue),
                      ],
                    ),
                  ),
                  // Row 4
                  Expanded(
                    child: Row(
                      children: [
                        _buildCalculatorButton("1"),
                        _buildCalculatorButton("2"),
                        _buildCalculatorButton("3"),
                        _buildCalculatorButton("+", color: Colors.blue),
                      ],
                    ),
                  ),
                  // Row 5
                  Expanded(
                    child: Row(
                      children: [
                        _buildCalculatorButton("0"),
                        _buildCalculatorButton("."),
                        _buildCalculatorButton("x²", color: Colors.blue),
                        _buildCalculatorButton("=", color: Colors.green),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}