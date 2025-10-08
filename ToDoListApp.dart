import 'dart:io';
import 'dart:convert';

class Todo {
  String task;
  bool isCompleted;

  Todo(this.task, {this.isCompleted = false});

  // Method to represent the Todo as a string
  @override
  String toString() {
    return '${task} ${isCompleted ? "(Completed)" : "(Pending)"}';
  }
}

class TodoList {
  List<Todo> tasks = [];

  // Add a task to the list
  void addTask(String task) {
    tasks.add(Todo(task));
  }

  // Mark a task as completed by index
  void markAsCompleted(int index) {
    if (index >= 0 && index < tasks.length) {
      tasks[index].isCompleted = true;
    } else {
      print('Invalid task number.');
    }
  }

  // Remove a task by index
  void removeTask(int index) {
    if (index >= 0 && index < tasks.length) {
      tasks.removeAt(index);
    } else {
      print('Invalid task number.');
    }
  }

  // Display all tasks
  void listTasks() {
    if (tasks.isEmpty) {
      print('No tasks available.');
    } else {
      for (int i = 0; i < tasks.length; i++) {
        print('$i. ${tasks[i]}');
      }
    }
  }

  // Save tasks to a file
  void saveToFile(String filename) {
    List<Map<String, dynamic>> taskList = tasks
        .map((task) => {'task': task.task, 'isCompleted': task.isCompleted})
        .toList();
    File(filename).writeAsStringSync(jsonEncode(taskList));
  }

  // Load tasks from a file
  void loadFromFile(String filename) {
    try {
      String content = File(filename).readAsStringSync();
      List<dynamic> taskList = jsonDecode(content);
      tasks = taskList.map((task) {
        return Todo(task['task'], isCompleted: task['isCompleted']);
      }).toList();
    } catch (e) {
      print('Error loading tasks: $e');
    }
  }
}

void main() {
  TodoList todoList = TodoList();

  // Load tasks from file on startup
  todoList.loadFromFile('todos.json');

  while (true) {
    print('\nTo-Do List Menu:');
    print('1. Add Task');
    print('2. Mark Task as Completed');
    print('3. Remove Task');
    print('4. List Tasks');
    print('5. Save & Exit');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        print('Enter task description:');
        String? task = stdin.readLineSync();
        if (task != null && task.isNotEmpty) {
          todoList.addTask(task);
          print('Task added.');
        }
        break;

      case '2':
        print('Enter task number to mark as completed:');
        String? indexInput = stdin.readLineSync();
        if (indexInput != null) {
          int? index = int.tryParse(indexInput);
          if (index != null) {
            todoList.markAsCompleted(index);
            print('Task marked as completed.');
          } else {
            print('Invalid input.');
          }
        }
        break;

      case '3':
        print('Enter task number to remove:');
        String? indexInput = stdin.readLineSync();
        if (indexInput != null) {
          int? index = int.tryParse(indexInput);
          if (index != null) {
            todoList.removeTask(index);
            print('Task removed.');
          } else {
            print('Invalid input.');
          }
        }
        break;

      case '4':
        todoList.listTasks();
        break;

      case '5':
        todoList.saveToFile('todos.json');
        print('Tasks saved. Exiting...');
        return;

      default:
        print('Invalid choice, please try again.');
    }
  }
}
