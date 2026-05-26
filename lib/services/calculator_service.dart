class CalculatorService {
  static String calculate(String expression) {
    try {
      String exp = expression.replaceAll('x', '*').replaceAll('÷', '/');
      exp = _handlePercentage(exp);
      double evalResult = _evaluateExpression(exp);
      return _formatResult(evalResult);
    } catch (e) {
      if (e.toString().contains('Cannot divide by zero')) {
        return 'Cannot divide by zero';
      }
      return 'Error';
    }
  }

  static String _formatResult(double value) {
    if (value % 1 == 0) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  static double _evaluateExpression(String expression) {
    List<String> tokens = _tokenize(expression);
    List<String> postfix = _infixToPostfix(tokens);
    return _evaluatePostfix(postfix);
  }

  static String _handlePercentage(String expression) {
    if (!expression.contains('%')) return expression;

    List<String> tokens = _tokenize(expression);
    for (int i = 0; i < tokens.length; i++) {
      if (tokens[i] == '%') {
        if (i >= 1) {
          try {
            double base = double.parse(tokens[i - 1]);
            tokens[i - 1] = (base / 100).toString();
            tokens[i] = '';
          } catch (e) {
            // Ignore parsing errors
          }
        }
      }
    }
    tokens.removeWhere((t) => t.isEmpty);
    return tokens.join();
  }

  static List<String> _tokenize(String expr) {
    final tokens = <String>[];
    String numberBuffer = '';

    for (int i = 0; i < expr.length; i++) {
      final ch = expr[i];

      if ('0123456789.'.contains(ch)) {
        numberBuffer += ch;
      } else if ('+-*/()%'.contains(ch)) {
        if (ch == '-' && (i == 0 || '()+-*/'.contains(expr[i - 1]))) {
          numberBuffer += ch;
          continue;
        }

        if (numberBuffer.isNotEmpty) {
          tokens.add(numberBuffer);
          numberBuffer = '';
        }
        tokens.add(ch);
      }
    }

    if (numberBuffer.isNotEmpty) tokens.add(numberBuffer);
    return tokens;
  }

  static List<String> _infixToPostfix(List<String> tokens) {
    final output = <String>[];
    final operators = <String>[];

    int precedence(String op) {
      if (op == '+' || op == '-') return 1;
      if (op == '*' || op == '/') return 2;
      return 0;
    }

    for (var token in tokens) {
      if (double.tryParse(token) != null) {
        output.add(token);
      } else if ('+-*/'.contains(token)) {
        while (operators.isNotEmpty &&
            precedence(operators.last) >= precedence(token)) {
          output.add(operators.removeLast());
        }
        operators.add(token);
      } else if (token == '(') {
        operators.add(token);
      } else if (token == ')') {
        while (operators.isNotEmpty && operators.last != '(') {
          output.add(operators.removeLast());
        }
        operators.removeLast();
      }
    }

    while (operators.isNotEmpty) {
      output.add(operators.removeLast());
    }

    return output;
  }

  static double _evaluatePostfix(List<String> tokens) {
    final stack = <double>[];

    for (var token in tokens) {
      if (double.tryParse(token) != null) {
        stack.add(double.parse(token));
      } else {
        if (stack.length < 2) throw Exception('Invalid expression');
        double b = stack.removeLast();
        double a = stack.removeLast();

        switch (token) {
          case '+':
            stack.add(a + b);
            break;
          case '-':
            stack.add(a - b);
            break;
          case '*':
            stack.add(a * b);
            break;
          case '/':
            if (b == 0) throw Exception('Cannot divide by zero');
            stack.add(a / b);
            break;
        }
      }
    }

    if (stack.isEmpty) throw Exception('Invalid expression');
    return stack.first;
  }
}
