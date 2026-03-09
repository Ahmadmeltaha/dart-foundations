// exploring all the different types dart has

void main() {
  // basic number types
  int age = 22;
  print(age.runtimeType);

  double height = 1.8;
  print(height.runtimeType);

  // strings and booleans
  String name = "ahmad";
  print(name.runtimeType);

  bool isStudent = false;
  print(isStudent.runtimeType);

  // list is like an array
  List<String> hobbies = ["football", "coding", "eating"];
  print(hobbies.runtimeType);

  // map is key-value pairs, dynamic means value can be any type
  Map<String, dynamic> me = {'name': "ahmad", 'age': 22};
  print(me.runtimeType);

  // var lets dart figure out the type on its own
  var city = "Amman";
  print(city.runtimeType);

  // dynamic can change type later, var can't
  dynamic country = "Jordan";
  print(country.runtimeType);

  // final = set once, can't change after
  final language = "Dart";
  print(language.runtimeType);

  // const = compile-time constant, even stricter than final
  const pi = 3.14;
  print(pi.runtimeType);

  // set doesn't allow duplicates, so "Dart" only shows up once
  Set<String> favLanguages = {"Dart", "C#", "JavaScript", "Dart"};
  print(favLanguages.runtimeType);
}
