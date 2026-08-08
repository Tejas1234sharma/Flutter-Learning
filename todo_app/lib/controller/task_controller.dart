import 'package:todo_app/controller/database_helper.dart';
import 'package:todo_app/model/task.dart';

class TaskController {
  List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  Future<void> loadTasks() async {
    _tasks = await DatabaseHelper().getTasks();
  }

  Future<void> addTask(String title) async {
    final task = Task(
      title: title,
      isDone: false,
      date: DateTime.now().toString(),
    );

    await DatabaseHelper().insertTask(task);
    await loadTasks();
  }

  Future<void> updateTaskStatus(Task task, bool isDone) async {
    final updatedTask = Task(
      id: task.id,
      title: task.title,
      isDone: isDone,
      date: task.date,
    );

    await DatabaseHelper().updateTask(updatedTask);
    await loadTasks();
  }

  Future<void> deleteTask(Task task) async {
    if (task.id == null) {
      throw Exception('Task ID is null. Cannot delete task.');
    }

    await DatabaseHelper().deleteTask(task.id!);
    await loadTasks();
  }
}