import 'dart:io';
import 'dart:math';

void main() {
  // Question 1: Circle Area & Circumference (Anonymous Function)
  print("Q1: Circle Area & Circumference");
  print("Enter the radius of the circle:");
  double radius = double.parse(stdin.readLineSync()!);

  var area = () => pi * radius * radius;
  var circumference = () => 2 * pi * radius;

  print("Area: ${area().toStringAsFixed(2)}");
  print("Circumference: ${circumference().toStringAsFixed(2)}\n");

  // Question 2: SuperBank & RBC Classes with Constructors
  print("Q2: SuperBank & RBC Classes");

  var sbDefault = SuperBank();
  var sbNamed = SuperBank.named();
  var sbParam = SuperBank.param("GlobalBank");

  var rbcDefault = RBC();
  var rbcNamed = RBC.named();
  var rbcParam = RBC.param("RBC Canada", "Maple Street");
  print("");

  // Question 3: Simple Calculator Using Lambda
  print("Q3: Simple Calculator");
  print("Enter first number:");
  double num1 = double.parse(stdin.readLineSync()!);
  print("Enter second number:");
  double num2 = double.parse(stdin.readLineSync()!);

  var add = (a, b) => a + b;
  var subtract = (a, b) => a - b;
  var multiply = (a, b) => a * b;
  var divide = (a, b) => a / b;

  print("Addition: ${add(num1, num2)}");
  print("Subtraction: ${subtract(num1, num2)}");
  print("Multiplication: ${multiply(num1, num2)}");
  print("Division: ${divide(num1, num2)}\n");

  // Question 4: Map of Names & Salaries
  print("Q4: Names with salary between 50000 and 75000");

  Map<String, double> salaries = {
    "Alice": 60000,
    "Bob": 48000,
    "Charlie": 70000,
    "David": 80000,
    "Eve": 52000
  };

  salaries.forEach((name, salary) {
    if (salary >= 50000 && salary <= 75000) {
      print(name);
    }
  });
  print("");

  // Question 5: List Operations (Numbers & Strings)
  print("Q5: List Operations");

  List<int> numbers = [5, 10, 15, 20, 25];
  print("Original numbers: $numbers");
  numbers.add(30);
  numbers.removeAt(0);
  numbers.sort();
  numbers.shuffle();
  print("Numbers after operations: $numbers");

  List<String> fruits = ["Apple", "Banana", "Cherry"];
  print("Original fruits: $fruits");
  fruits.add("Mango");
  fruits.remove("Banana");
  fruits.sort();
  fruits.shuffle();
  print("Fruits after operations: $fruits");
}

// Classes for Question 2
class SuperBank {
  String bankName;

  SuperBank() : bankName = "SuperBank" {
    print("SuperBank default constructor called");
  }

  SuperBank.named() : bankName = "SuperBank Named" {
    print("SuperBank named constructor called");
  }

  SuperBank.param(this.bankName) {
    print("SuperBank parameterized constructor called for $bankName");
  }
}

class RBC extends SuperBank {
  String branch;

  RBC() : branch = "Downtown", super() {
    print("RBC default constructor called");
  }

  RBC.named() : branch = "Uptown", super.named() {
    print("RBC named constructor called");
  }

  RBC.param(String bankName, this.branch) : super.param(bankName) {
    print("RBC parameterized constructor called for $bankName at $branch branch");
  }
}
