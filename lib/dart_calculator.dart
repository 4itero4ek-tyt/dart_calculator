import 'dart:io';
import 'dart:math';


int calculate() {
  return 6 * 7;
}

menu(){
  print('- Калькулятор -');
  print('Доступные операции:');
  print('1.  Арифметические: +, -, *, /, ~/, %, pow');
  print('2.  Сравнения: ==, !=, >, <, >=, <=');
  print('3.  Логические: &&, ||, !');
  print('Введите "exit" для выхода\n');
}

arif(operation){
  stdout.write('Введите первое число: ');
  double num1 = double.parse(stdin.readLineSync()!);
  
  stdout.write('Введите второе число: ');
  double num2 = double.parse(stdin.readLineSync()!);

  double result;
  
  switch (operation) {
    case '+':
      result = num1 + num2;
      print('Результат: $num1 + $num2 = $result');
      return;
    case '-':
      result = num1 - num2;
      print('Результат: $num1 - $num2 = $result');
      return;
    case '*':
      result = num1 * num2;
      print('Результат: $num1 * $num2 = $result');
      return;
    case '/':
      if (num2 == 0) {
        print('Ошибка: деление на ноль!');
        return;
      }
      result = num1 / num2;
      print('Результат: $num1 / $num2 = $result');
      return;
    case '~/':
      if (num2 == 0) {
        print('Ошибка: деление на ноль!');
        return;
      }
      int intResult = num1.toInt() ~/ num2.toInt();
      print('Результат: ${num1.toInt()} ~/ ${num2.toInt()} = $intResult');
      return;
    case '%':
      if (num2 == 0) {
        print('Ошибка: деление на ноль!');
        return;
      }
      result = num1 % num2;
      print('Результат: $num1 % $num2 = $result');
      return;
    case 'pow':
      result = pow(num1, num2).toDouble();
      print('Результат: pow($num1, $num2) = $result');
      return;
  }
}

sarvnenie(operation){
  stdout.write('Введите первое число: ');
  double num1 = double.parse(stdin.readLineSync()!);
  
  stdout.write('Введите второе число: ');
  double num2 = double.parse(stdin.readLineSync()!);

  bool result;

  if (operation == '==') {
    result = num1 == num2;
    print('Результат: $num1 == $num2 → $result');
  } else if (operation == '!=') {
    result = num1 != num2;
    print('Результат: $num1 != $num2 → $result');
  } else if (operation == '>') {
    result = num1 > num2;
    print('Результат: $num1 > $num2 → $result');
  } else if (operation == '<') {
    result = num1 < num2;
    print('Результат: $num1 < $num2 → $result');
  } else if (operation == '>=') {
    result = num1 >= num2;
    print('Результат: $num1 >= $num2 → $result');
  } else if (operation == '<=') {
    result = num1 <= num2;
    print('Результат: $num1 <= $num2 → $result');
  }
}



logic(operation){
  if (operation == '!') {
    stdout.write('Введите логическое значение (true/false): ');
    bool value = stdin.readLineSync()?.toLowerCase() == 'true';
    bool result = !value;
    print('Результат: !$value → $result');
  } else {
    stdout.write('Введите первое логическое значение (true/false): ');
    bool bool1 = stdin.readLineSync()?.toLowerCase() == 'true';
    
    stdout.write('Введите второе логическое значение (true/false): ');
    bool bool2 = stdin.readLineSync()?.toLowerCase() == 'true';

    if (operation == '&&') {
      bool result = bool1 && bool2;
      print('Результат: $bool1 && $bool2 → $result');
    } else if (operation == '||') {
      bool result = bool1 || bool2;
      print('Результат: $bool1 || $bool2 → $result');
    }
  }
}