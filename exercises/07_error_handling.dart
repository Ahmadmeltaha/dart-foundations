// custom exception and try/catch/finally demo

// custom exception class - implements Exception interface
class NegativeAgeException implements Exception {
  String message;
  NegativeAgeException(this.message);

  @override
  String toString() => "NegativeAgeException: $message";
}

void checkAge(int age) {
  if (age < 0) {
    throw NegativeAgeException("Age cannot be negative");
  }
}

void processAge(int age) {
  try {
    checkAge(age);
  } on NegativeAgeException {
    // rethrow passes the exception up to whoever called this function
    print("Saw an error, passing it ...");
    rethrow;
  }
}

void main() {
  try {
    processAge(-2);
    // on catches a specific exception type
  } on NegativeAgeException catch (e) {
    print(e);
  } catch (e) {
    // generic catch for anything else
    print("An error occurred: $e");
  } finally {
    // finally always runs no matter what
    print("Always runs");
  }
}
