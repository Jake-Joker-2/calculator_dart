import 'dart:io';
import 'dart:math';

void main() {
  print("Введите первое число:");
  double a = double.parse(stdin.readLineSync()!);

  print("Введите второе число:");
  double b = double.parse(stdin.readLineSync()!);

  print("""
Выберите операцию:
Арифметика: +  -  *  /  ~/  %  pow
Сравнение: ==  !=  >  <  >=  <=
Логика: &&  ||  !
""");

  String op = stdin.readLineSync()!;

  switch (op) {
    case '+':
      print("Результат: ${a + b}");
      break;

    case '-':
      print("Результат: ${a - b}");
      break;

    case '*':
      print("Результат: ${a * b}");
      break;

    case '/':
      if (b == 0) {
        print("Ошибка: деление на ноль");
      } else {
        print("Результат: ${a / b}");
      }
      break;

    case '~/':
      if (b == 0) {
        print("Ошибка: деление на ноль");
      } else {
        print("Результат: ${a ~/ b}");
      }
      break;

    case '%':
      if (b == 0) {
        print("Ошибка: деление на ноль");
      } else {
        print("Результат: ${a % b}");
      }
      break;

    case 'pow':
      print("Результат: ${pow(a, b)}");
      break;

    case '==':
      print("Результат: ${a == b}");
      break;

    case '!=':
      print("Результат: ${a != b}");
      break;

    case '>':
      print("Результат: ${a > b}");
      break;

    case '<':
      print("Результат: ${a < b}");
      break;

    case '>=':
      print("Результат: ${a >= b}");
      break;

    case '<=':
      print("Результат: ${a <= b}");
      break;

    case '&&':
      print("Результат: ${(a > 0) && (b > 0)}");
      break;

    case '||':
      print("Результат: ${(a > 0) || (b > 0)}");
      break;

    case '!':
      print("Результат: ${!(a > b)}");
      break;

    default:
      print("Ошибка: неизвестная операция");
  }
}