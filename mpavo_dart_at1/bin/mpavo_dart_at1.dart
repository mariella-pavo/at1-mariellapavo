import 'dart:io';
import 'package:riverpod/riverpod.dart';
import 'package:mpavo_dart_at1/providers.dart';

void main() {
  final container = ProviderContainer();
  final taskService = container.read(taskServiceProvider);

  while (true) {
    print('\n=== TO-DO LIST ===');
    print('1. Add Task');
    print('2. View Tasks');
    print('3. Exit');
    stdout.write('Choose: ');

    String? choice = stdin.readLineSync();

    if (choice == '1') {
      stdout.write('Enter task: ');
      String? task = stdin.readLineSync();

      if (task != null && task.isNotEmpty) {
        taskService.addTask(task);
        print('Task added!');
      }

    } else if (choice == '2') {
      print('\nTasks:');

      var tasks = taskService.getTasks();

      if (tasks.isEmpty) {
        print('No tasks yet.');
      } else {
        for (int i = 0; i < tasks.length; i++) {
          print('${i + 1}. ${tasks[i].title}');
        }
      }

    } else if (choice == '3') {
      print('Goodbye!');
      break;
    } else {
      print('Invalid choice.');
    }
  }
}