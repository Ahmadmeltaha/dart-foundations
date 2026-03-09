// enhanced enums - each value has properties and methods

enum Day {
  // each day gets a label string and a weekend flag
  monday("Monday", false),
  tuesday("Tuesday", false),
  wednesday("Wednesday", false),
  thursday("Thursday", false),
  friday("Friday", false),
  saturday("Saturday", true),
  sunday("Sunday", true);

  final String label;
  final bool isWeekend;

  // const constructor since enums are compile-time constants
  const Day(this.label, this.isWeekend);

  // getter that returns the category based on isWeekend
  String get category => isWeekend ? "Weekend" : "Weekday";
}

void main() {
  for (var day in Day.values) {
    // switch expression - cleaner than a bunch of if/else
    // _ is the default case, catches everything else
    String type = switch (day) {
      Day.saturday || Day.sunday => "Weekend",
      _ => "Weekday",
    };
    print("${day.label}: $type");
  }

  print("\nsaturday is a weekend? ${Day.saturday.isWeekend}");
  print("friday is a ${Day.friday.category}");
}
