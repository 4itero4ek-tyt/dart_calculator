import 'package:dart_calculator/dart_calculator.dart' as dart_calculator;
import 'dart:io';

void main() {
  while (true) {
    dart_calculator.menu();
    stdout.write('Введите операцию: ');
    String? operation = stdin.readLineSync()?.trim();

    if (operation == null || operation.toLowerCase() == 'exit') {
      print('До свидания!');
      break;
    }

    // Арифметические операции
    if (['+', '-', '*', '/', '~/', '%', 'pow'].contains(operation)) {
      dart_calculator.arif(operation);
    }
    // Операции сравнения
    else if (['==', '!=', '>', '<', '>=', '<='].contains(operation)) {
      dart_calculator.sarvnenie(operation);
    }
    // Логические операции (оценка 5)
    else if (['&&', '||', '!'].contains(operation)) {
      dart_calculator.logic(operation);
    } else {
      print('Неизвестная операция. Попробуйте снова.');
    }
    sleep(Duration(seconds: 2));
    print('\n'*10);
  }
}