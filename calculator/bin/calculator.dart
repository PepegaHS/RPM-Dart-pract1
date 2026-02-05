import 'dart:ffi';
import 'dart:io';
import 'dart:math';

void main(List<String> arguments) {

  bool continueCalculation = true;
  while(continueCalculation)
  {
  
    print("Введите операцию (+, -, *, /, ~/, %, pow, ==, !=, >, <, >=, <=, &&, ||, !): ");
    String? operation = stdin.readLineSync();


    double a;
    double b;

    try {
      print("Введите число a: ");
      a = double.parse(stdin.readLineSync()!);

      print("Введите число b:");
      b = double.parse(stdin.readLineSync()!);

    }
    catch (e) {
      print("Ошибка: Введите число!");
      a = double.parse(stdin.readLineSync()!);

      print("Введите число b:");
      b = double.parse(stdin.readLineSync()!);

    }


    switch (operation)
    {
      case "+":
        print(a+b);
        break;
      case "-":
      print(a-b);
        break;
      case "*":
        print(a*b);
        break;
      case "/":
        if (b != 0) {
          print(a / b);
        } else {
          print("Ошибка: Деление на ноль!");
        }
        break;
      case "~/":
        if (b != 0) {
          print(a ~/ b);
        } else {
          print("Ошибка: Деление на ноль!");
        }
        break;
      case "%":
        print(a%b);
        break;
      case "pow":
        print(pow(a, b));   
        break;

      case "==":
        print(a==b);
        break;
      case "!=":
        print(a!=b);
        break;
      case ">":
        print(a>b);
        break;
      case "<":
        print(a<b);
        break;
      case ">=":
        print(a>=b);
        break;
      case "<=":
        print(a<=b);
        break;

      case "&&":
        print((a != 0) && (b != 0));
        break;
      case "||":
        print((a != 0) || (b != 0));
        break;
      case "!":
        print(!(a != 0));
        print(!(b != 0));
        break;

      default:
        print("Ошибка: Неверная операция!");
        break;

    }
    print("Хотите продолжить? (y/n): ");
    String? answer = stdin.readLineSync();
    if (answer == null || answer.toLowerCase() != 'n' || answer.toLowerCase() == "1" ) {
      continueCalculation = true;
    }
    else
    {
      print("Пока!");
      continueCalculation = false;
    }
  }
}
