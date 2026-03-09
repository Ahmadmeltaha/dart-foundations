import 'dart:math';

// abstract class = can't create an instance directly, just a blueprint
abstract class Shape {
  double area();
  double perimeter();
}

// mixin adds extra behavior without full inheritance
mixin Printable {
  void describe() {
    print("Shape: ${runtimeType}, Area: ${area()}, Perimeter: ${perimeter()}");
  }

  // need these here so describe() can call them
  double area();
  double perimeter();
}

// extends Shape for the contract, with Printable for the describe() method
class Circle extends Shape with Printable {
  double radius;
  // this.radius is shorthand for assigning in constructor
  Circle(this.radius);

  @override
  double area() => pi * radius * radius;

  @override
  double perimeter() => 2 * pi * radius;
}

class Rectangle extends Shape with Printable {
  double width;
  double height;
  Rectangle(this.width, this.height);

  @override
  double area() => width * height;

  @override
  double perimeter() => 2 * (width + height);
}

class Triangle extends Shape with Printable {
  // needs all 3 sides for perimeter and base+height for area
  double a, b, c;
  double base, height;
  Triangle(this.a, this.b, this.c, this.base, this.height);
  @override
  double area() => 0.5 * base * height;
  @override
  double perimeter() => a + b + c;
}

void main() {
  var circle = Circle(5);
  circle.describe();

  var rectangle = Rectangle(4, 6);
  rectangle.describe();

  var triangle = Triangle(3, 4, 5, 3, 4);
  triangle.describe();
}
