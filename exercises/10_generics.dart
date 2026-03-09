// generics - T is a placeholder for whatever type you want to use

class Stack<T> {
  List<T> items = [];
  void push(T item) => items.add(item);
  T pop() {
    if (isEmpty) throw Exception("Stack is empty");
    // removeLast pops the top item off
    return items.removeLast();
  }

  T peek() {
    if (isEmpty) throw Exception("Stack is empty");
    return items.last;
  }

  bool get isEmpty => items.isEmpty;
  int get size => items.length;
}

// Pair holds two values that can be different types
class Pair<A, B> {
  A first;
  B second;
  Pair(this.first, this.second);
  @override
  String toString() => "Pair($first, $second)";
}

void main() {
  // using Stack with int
  Stack<int> intStack = Stack();
  intStack.push(2);
  intStack.push(4);
  intStack.push(6);
  print("Size: ${intStack.size}");
  print("Peek: ${intStack.peek()}");
  print("Pop: ${intStack.pop()}");
  print("Size after Pop: ${intStack.size}");
  print("isEmpty: ${intStack.isEmpty}");

  // same Stack class but with String now
  Stack<String> StringStack = Stack();

  StringStack.push("Hello");
  StringStack.push("Fluter");

  print("Top: ${StringStack.peek()}");
  print("Pop: ${StringStack.pop()}");

  // Pair with String and int
  Pair<String, int> person = Pair("Ahmad", 22);
  print(person);
  print("Name: ${person.first}, Age: ${person.second}");

  Pair<String, bool> status = Pair("isLoggedIn", true);
  print(status);
}
