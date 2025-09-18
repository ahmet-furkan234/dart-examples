import 'dart:io';

void main() {
  int? proccess = 0;
  String? todo;
  List<String> todos = [];
  do {
    print("-----------------------------------");
    print("1 : List Todo");
    print("2 : Add Todo");
    print("3 : Update Todo");
    print("4 : Delete Todo");
    print("5 : Exit Program");
    print("-----------------------------------");
    proccess = int.tryParse(stdin.readLineSync() ?? "");
    if (proccess == null || (proccess < 1 || proccess > 5)) {
      print("Invalid proccess");
      continue;
    }

    switch (proccess) {
      case 1:
        print("");
        print("----------------------------");
        print("");
        if (todos.length == 0) {
          print("There is no todo");
        } else {
          for (var i = 0; i < todos.length; i++) {
            print("$i - " + todos[i]);
          }
        }
        print("");
        print("----------------------------");
        break;
      case 2:
        stdout.write("Text : ");
        todo = stdin.readLineSync();
        if (todo == null) {
          print("Invalid proccess");
          continue;
        }
        todos.add(todo);
        print("Todo added succesfuly");
        break;
      case 3:
        stdout.write("Id : ");
        int? id = int.tryParse(stdin.readLineSync() ?? "");
        if (id == null || id >= todos.length || id < 0) {
          print("Invalid proccess");
          continue;
        }

        stdout.write("Text : ");
        todo = stdin.readLineSync();
        if (todo == null) {
          print("Invalid proccess");
          continue;
        }

        todos[id] = todo;
        print("Todo updated succesfuly");
        break;
      case 4:
        stdout.write("Id : ");
        int? id = int.tryParse(stdin.readLineSync() ?? "");
        if (id == null || id >= todos.length || id < 0) {
          print("Invalid proccess");
          continue;
        }

        todos.removeAt(id);
        print("Todo removed succesfuly");
        break;
      case 5:
        print("Program closing...");
        exit(0);
    }
  } while (true);
}
