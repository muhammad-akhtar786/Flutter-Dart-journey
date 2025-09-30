import 'dart:math';

abstract class Shape {
  double area();
  void displayInfo();
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  double area() {
    return pi * radius * radius;
  }

  @override
  void displayInfo() {
    print("This is a Circle");
    print("Radius: $radius");
    print("Area: ${area()}");
  }
}

class Rectangle extends Shape {
  double width;
  double height;

  Rectangle(this.width, this.height);

  @override
  double area() {
    return width * height;
  }

  @override
  void displayInfo() {
    print("This is a Rectangle");
    print("Width: $width, Height: $height");
    print("Area: ${area()}");
  }
}

void main() {
  Shape circle = Circle(5);
  Shape rectangle = Rectangle(4, 6);

  circle.displayInfo();
  print("-------------------");
  rectangle.displayInfo();
}
