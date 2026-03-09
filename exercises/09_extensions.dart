// extension methods - adding new methods to existing types without modifying them

extension StringExtension on String {
  // this[0] grabs the first character, then we uppercase it
  String capitalize() => this[0].toUpperCase() + substring(1);
  // simple email check - not bulletproof but good enough
  bool get isEmail => contains("@") && contains(".");
  int get wordCount => trim().split(' ').length;
}

extension IntExtension on int {
  bool get isEven => this % 2 == 0;
  // recursive - keeps multiplying until it hits 1
  int factorial() {
    if (this <= 1) return 1;
    return this * (this - 1).factorial();
  }

  // only handles the base roman numeral values for now
  String toRoman() {
    if (this == 1) return "I";
    if (this == 5) return "V";
    if (this == 10) return "X";
    if (this == 50) return "L";
    if (this == 100) return "C";
    if (this == 500) return "D";
    if (this == 1000) return "M";
    return "";
  }
}

extension ListExtension on List<int> {
  int get sum => reduce((a, b) => a + b);

  double get average => sum / length;

  // reduce compares pairs and keeps the bigger one
  int get max => reduce((a, b) => a > b ? a : b);
}

void main() {
  print("ahmad".capitalize());
  print("ahmad@gmail.com".isEmail);
  print("hello man".wordCount);

  print(4.isEven);
  print(5.factorial());
  print(10.toRoman());

  List<int> numbers = [1, 4, 1, 17, 8];
  print(numbers.sum);
  print(numbers.average);
  print(numbers.max);
}
