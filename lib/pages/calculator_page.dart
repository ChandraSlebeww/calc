import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/calc_button.dart';
import '../services/calculator_service.dart';
import '../state/app_state.dart';
import '../models/calculation_record.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _history = '';
  String _result = '0';

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'AC') {
        _history = '';
        _result = '0';
      } else if (value == '⌫') {
        if (_history.isNotEmpty) {
          _history = _history.substring(0, _history.length - 1);
        }
      } else if (value == '=') {
        if (_history.isEmpty) return;
        final expression = _history;
        _result = CalculatorService.calculate(expression);
        
        if (_result != 'Error' && _result != 'Cannot divide by zero') {
          AppState.instance.addHistory(CalculationRecord(
            expression: expression,
            result: _result,
            createdAt: DateTime.now(),
          ));
        }
        _history = '';
      } else if (value == '±') {
        if (_history.isNotEmpty) {
          if (_history.startsWith('-') && !_history.substring(1).contains(RegExp(r'[+\-*/]'))) {
             _history = _history.substring(1);
          } else if (!_history.contains(RegExp(r'[+\-*/]'))) {
             _history = '-$_history';
          } else {
             if (_history.startsWith('-(') && _history.endsWith(')')) {
               _history = _history.substring(2, _history.length - 1);
             } else {
               _history = '-($_history)';
             }
          }
        }
      } else {
        if (_history == '' && value != 'AC') {
          _history = value;
        } else {
          _history += value;
        }
      }
    });
  }

  Widget _buildButtonRow(List<Widget> buttons) {
    return Expanded(child: Row(children: buttons));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 3,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            color: AppColors.background,
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  child: Text(
                    _history,
                    style: const TextStyle(
                      fontSize: 24,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Divider(color: Colors.white.withValues(alpha: 0.05)),
                const SizedBox(height: 8),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    key: ValueKey(_result),
                    child: Text(
                      _result,
                      style: TextStyle(
                        fontSize: _result.length > 10 ? 36 : 48,
                        fontWeight: FontWeight.bold,
                        color: _result == 'Error' || _result == 'Cannot divide by zero' 
                            ? AppColors.error 
                            : AppColors.primaryText,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: Container(
                  color: AppColors.background,
                  child: Column(
                    children: [
                      _buildButtonRow([
                        CalcButton(text: 'AC', color: AppColors.surface, textColor: AppColors.warning, onPressed: () => _onButtonPressed('AC')),
                        CalcButton(text: '±', color: AppColors.surface, textColor: AppColors.warning, onPressed: () => _onButtonPressed('±')),
                        CalcButton(text: '%', color: AppColors.surface, textColor: AppColors.warning, onPressed: () => _onButtonPressed('%')),
                      ]),
                      _buildButtonRow([
                        CalcButton(text: '7', onPressed: () => _onButtonPressed('7')),
                        CalcButton(text: '8', onPressed: () => _onButtonPressed('8')),
                        CalcButton(text: '9', onPressed: () => _onButtonPressed('9')),
                      ]),
                      _buildButtonRow([
                        CalcButton(text: '4', onPressed: () => _onButtonPressed('4')),
                        CalcButton(text: '5', onPressed: () => _onButtonPressed('5')),
                        CalcButton(text: '6', onPressed: () => _onButtonPressed('6')),
                      ]),
                      _buildButtonRow([
                        CalcButton(text: '1', onPressed: () => _onButtonPressed('1')),
                        CalcButton(text: '2', onPressed: () => _onButtonPressed('2')),
                        CalcButton(text: '3', onPressed: () => _onButtonPressed('3')),
                      ]),
                      _buildButtonRow([
                        CalcButton(text: '0', onPressed: () => _onButtonPressed('0')),
                        CalcButton(text: '.', onPressed: () => _onButtonPressed('.')),
                        CalcButton(text: '⌫', onPressed: () => _onButtonPressed('⌫')),
                      ]),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  color: AppColors.background,
                  child: Column(
                    children: [
                      CalcButton(text: '÷', color: AppColors.surface, textColor: AppColors.aquaAccent, onPressed: () => _onButtonPressed('÷')),
                      CalcButton(text: 'x', color: AppColors.surface, textColor: AppColors.aquaAccent, onPressed: () => _onButtonPressed('x')),
                      CalcButton(text: '-', color: AppColors.surface, textColor: AppColors.aquaAccent, onPressed: () => _onButtonPressed('-')),
                      CalcButton(text: '+', color: AppColors.surface, textColor: AppColors.aquaAccent, onPressed: () => _onButtonPressed('+')),
                      CalcButton(text: '=', color: AppColors.aquaAccent, textColor: AppColors.primaryText, onPressed: () => _onButtonPressed('=')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
