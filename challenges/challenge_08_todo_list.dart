// todo list with file I/O - saves and loads from todos.json

import 'dart:io';
import 'dart:convert';

enum Priority { high, medium, low }

class Todo {
  String title;
  Priority priority;
  DateTime dueDate;
  bool isComplete;

  Todo(this.title, this.priority, this.dueDate, {this.isComplete = false});

  // converts todo to a map so we can save it as json
  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "priority": priority.name,
      "dueDate": dueDate.toIso8601String(),
      "isComplete": isComplete,
    };
  }

  // creates a Todo from a json map
  // firstWhere finds the matching enum value by name
  static Todo fromJson(Map<String, dynamic> json) {
    return Todo(
      json["title"],
      Priority.values.firstWhere((p) => p.name == json["priority"]),
      DateTime.parse(json["dueDate"]),
      isComplete: json["isComplete"],
    );
  }
}

// reads todos.json if it exists, otherwise returns empty list
List<Todo> loadTodos() {
  File file = File("todos.json");
  if (file.existsSync()) {
    String content = file.readAsStringSync();
    List<dynamic> jsonList = jsonDecode(content);
    return jsonList.map((j) => Todo.fromJson(j)).toList();
  }
  return [];
}

// writes all todos to todos.json
void saveTodos(List<Todo> todos) {
  File file = File("todos.json");
  file.writeAsStringSync(jsonEncode(todos.map((t) => t.toJson()).toList()));
}

void listTodos(List<Todo> todos) {
  if (todos.isEmpty) {
    print("no todos");
    return;
  }

  // sort by priority first (high=0, medium=1, low=2), then by date
  todos.sort((a, b) {
    int p = a.priority.index.compareTo(b.priority.index);
    if (p != 0) return p;
    return a.dueDate.compareTo(b.dueDate);
  });

  for (int i = 0; i < todos.length; i++) {
    Todo t = todos[i];
    String status = t.isComplete ? "done" : "not done";
    // split datetime to only show the date part
    print(
      "$i. ${t.title} [${t.priority.name}] due ${t.dueDate.toString().split(' ')[0]} - $status",
    );
  }
}

void main() {
  List<Todo> todos = loadTodos();
  print("todo list");

  while (true) {
    print("commands: add, list, complete, delete, quit");

    stdout.write("\n> ");
    String? command = stdin.readLineSync()?.trim();

    if (command == "add") {
      stdout.write("title: ");
      String title = stdin.readLineSync() ?? "";

      stdout.write("priority (high/medium/low): ");
      String priorityStr = stdin.readLineSync() ?? "low";
      // orElse defaults to low if the user types something weird
      Priority priority = Priority.values.firstWhere(
        (p) => p.name == priorityStr,
        orElse: () => Priority.low,
      );

      stdout.write("due date (YYYY-MM-DD): ");
      String dateStr = stdin.readLineSync() ?? "";
      DateTime dueDate = DateTime.parse(dateStr);

      todos.add(Todo(title, priority, dueDate));
      saveTodos(todos);
      print("todo added");
    } else if (command == "list") {
      listTodos(todos);
    } else if (command == "complete") {
      listTodos(todos);
      stdout.write("index: ");
      int index = int.parse(stdin.readLineSync() ?? "0");
      if (index >= 0 && index < todos.length) {
        todos[index].isComplete = true;
        saveTodos(todos);
        print("done");
      } else {
        print("invalid index");
      }
    } else if (command == "delete") {
      listTodos(todos);
      stdout.write("index: ");
      int index = int.parse(stdin.readLineSync() ?? "0");
      if (index >= 0 && index < todos.length) {
        todos.removeAt(index);
        saveTodos(todos);
        print("deleted");
      } else {
        print("invalid index");
      }
    } else if (command == "quit") {
      print("bye");
      break;
    } else {
      print("unknown command");
    }
  }
}
