// fizzbuzz with customizable numbers (bonus)

// returns a list instead of just printing (bonus)
// fizzNum and buzzNum let you change the default 3 and 5
List<String> fizzBuzz(int n, {int fizzNum = 3, int buzzNum = 5}) {
  List<String> results = [];
  for (int i = 1; i <= n; i++) {
    // check both first, otherwise it would match one of the singles
    if (i % fizzNum == 0 && i % buzzNum == 0) {
      results.add("FizzBuzz");
    } else if (i % fizzNum == 0) {
      results.add("Fizz");
    } else if (i % buzzNum == 0) {
      results.add("Buzz");
    } else {
      results.add(i.toString());
    }
  }
  return results;
}

void main() {
  print(fizzBuzz(20, fizzNum: 4, buzzNum: 6).join(", "));
}
