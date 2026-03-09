// typedef gives a name to a function signature so i can reuse it
typedef MathOperation = int Function(int a, int b);

// arrow syntax for simple one-liner functions
int add(int a, int b) => a + b;
int multiply(int a, int b) => a * b;

// higher order function - takes a function as a parameter
void calculate(int x, int y, MathOperation op) {
  print(op(x, y));
}

// closure - count lives inside makeCounter and remembers its value between calls
Function makeCounter() {
  int count = 0;

  return () {
    count++;
    print(count);
  };
}

// anonymous function, no name needed
var sayMyName = () {
  print("Ahmad");
};

int sum(int a, int b) => a + b;

// named params go inside curly braces, can have default values
void greet(String name, {String city = "Amman"}) {
  print("$name lives in $city");
}

// all named params with defaults
void football({String team = "", String player = ""}) {
  print("my favorite team is $team and my favorite player is $player");
}

// positional params - order matters
void marks(String name, int score) {
  print("Hi $name, your score is $score");
}

void main() {
  marks("Ahmad", 88);
  football(player: "Sergio Ramos", team: "Real Madrid");
  greet("Ahmad");
  greet("Ahmad", city: "Zarqa");
  print(sum(4, 6));
  sayMyName();

  // calling the closure multiple times, count goes up each time
  var counter = makeCounter();
  counter();
  counter();
  counter();

  // passing functions as arguments
  calculate(11, 7, add);
  calculate(5, 6, multiply);
}
