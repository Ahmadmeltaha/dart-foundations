// null safety basics - how dart handles null values

void main() {
  // ? means this variable can be null
  String? name = null;
  // ?. only calls .length if name isn't null, otherwise returns null
  print(name?.length);

  // ?? gives a fallback value if the left side is null
  String? name2 = null;
  print(name2 ?? "Guest");

  // ??= only assigns if the variable is currently null
  String? name3 = null;
  name3 ??= "Guest";
  print(name3);

  // ! tells dart "trust me this is not null" - will crash if it actually is
  String? name4 = "Ahmad";
  print(name4!.length);

  // late = i'll set this later, dart trusts me
  late int age;
  age = 22;
  print(age);

  // required forces the caller to pass this parameter
  void message({required String text}) {
    print(text);
  }

  message(text: "Hello, I am Ahmad");
}
