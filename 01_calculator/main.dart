import 'dart:io';

void main() {
  int num1 = getNumber("Enter First Number :");
  int num2 = getNumber("Enter Second Number :");
  int? proc;
  late int result;
  print("Operators");
  print("-------------");
  print("1 : +");
  print("2 : -");
  print("3 : *");
  print("4 : ~/");
  print("-------------");
  stdout.write("Enter Operator Number : ");

  proc = int.tryParse(stdin.readLineSync() ?? "");
  if (proc == null || (proc < 1 || proc > 4)) {
    print("Invalid operator");
    print("Program closing...");
    exit(-1);
  }

  switch (proc) {
    case 1:
      result = num1 + num2;
      print("$num1 + $num2 = $result");
      break;
    case 2:
      result = num1 - num2;
      print("$num1 - $num2 = $result");
      break;
    case 3:
      result = num1 * num2;
      print("$num1 * $num2 = $result");
      break;
    case 4:
      if (num2 == 0) {
        print("Invalid divide process");
        print("Program closing...");
        exit(-1);
      }
      result = num1 ~/ num2;
      print("$num1 ~/ $num2 = $result");
  }
}

int getNumber(String message) {
  int? num;
  int tryCount = 0;
  do {
    stdout.write(message);
    num = int.tryParse(stdin.readLineSync() ?? "");
    if (num == null) {
      print("Invalid number. Try again.");
      tryCount++;
    }
    if (tryCount == 3) {
      print("Program closing...");
      exit(-1);
    }
  } while (num == null);
  return num;
}
