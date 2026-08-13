import '../models/task.dart';

class TaskService {
  final List<Task> tasks = [];

  void addTask(String title) {
    tasks.add(Task(title));
  }

  List<Task> getTasks() {
    return tasks;
  }
}