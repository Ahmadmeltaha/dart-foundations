import 'dart:io';
import 'dart:math';

// stores last 10 calculations
List<String> history = [];

double add(double a, double b) => a + b;
double subtract(double a, double b) => a - b;
double multiply(double a, double b) => a * b;

double divide(double a, double b) {
  if (b == 0) throw Exception("Cannot divide by zero");
  return a / b;
}

double power(double a, double b) => pow(a, b).toDouble();

double modulo(double a, double b) => a % b;

double squareRoot(double a) {
  if (a < 0)
    throw Exception("Cannot calculate square root of a negative number");
  return sqrt(a);
}

// only keeps the last 10 entries
void addToHistory(String entry) {
  history.add(entry);
  if (history.length > 10) history.removeAt(0);
}

void showHistory() {
  if (history.isEmpty) {
    print("No calculations yet.");
    return;
  }
  for (int i = 0; i < history.length; i++) {
    print("${i + 1}. ${history[i]}");
  }
}

void processInput(String input) {
  List<String> parts = input.trim().split(' ');

  try {
    // sqrt is a special case - only takes one number
    if (parts[0] == 'sqrt') {
      double a = double.parse(parts[1]);
      double result = squareRoot(a);
      print("Result: $result");
      addToHistory("sqrt ${parts[1]} = $result");
      return;
    }

    // normal operations: split into number operator number
    double a = double.parse(parts[0]);
    String op = parts[1];
    double b = double.parse(parts[2]);
    double result;

    // pick the right operation based on the operator
    switch (op) {
      case '+':
        result = add(a, b);
        break;
      case '-':
        result = subtract(a, b);
        break;
      case '*':
        result = multiply(a, b);
        break;
      case '/':
        result = divide(a, b);
        break;
      case '^':
        result = power(a, b);
        break;
      case '%':
        result = modulo(a, b);
        break;
      default:
        print("Unknown operator: $op");
        return;
    }
    print("Result: $result");
    addToHistory("$a $op $b = $result");
  } catch (e) {
    print("Error: $e");
    addToHistory("$input = Error");
  }
}

void main() {
  print("=== Dart CLI Calculator ===");
  print(
    "Type 'help' for commands, 'history' for past calculations, 'quit' to exit\n",
  );

  int totalCalculations = 0;
  while (true) {
    stdout.write("> ");
    String? input = stdin.readLineSync()?.trim();
    if (input == null || input.isEmpty) continue;

    if (input == 'quit' || input == 'exit') {
      print("Goodbye! Total calculations: $totalCalculations");
      break;
    }
    if (input == 'history') {
      showHistory();
      continue;
    }

    if (input == 'help') {
      print("Operations: + - * / ^ % sqrt");
      print("Commands: history, quit, exit");
      continue;
    }
    processInput(input);
    totalCalculations++;
  }
}
