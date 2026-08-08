import 'package:flutter/material.dart';
import 'package:todo_app/controller/task_controller.dart';
import 'package:todo_app/view/add_task.dart';

class Home extends StatefulWidget {
  final TaskController controller;

  const Home({
    super.key,
    required this.controller,
  });

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late TaskController _taskController;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    _taskController = widget.controller;
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    await _taskController.loadTasks();

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo App"),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTask(
                taskController: _taskController,
              ),
            ),
          );

          if (result == true) {
            await _loadTasks();
          }
        },
        child: const Icon(Icons.add),
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : _taskController.tasks.isEmpty
              ? const Center(
                  child: Text("No tasks yet"),
                )
              : ListView.builder(
                  itemCount: _taskController.tasks.length,
                  itemBuilder: (context, index) {
                    final task = _taskController.tasks[index];

                    return ListTile(
                      title: Text(task.title),
                      subtitle: Text(task.date),
                      trailing: Checkbox(
                        value: task.isDone,
                        onChanged: (value) async {
                          await _taskController.updateTaskStatus(
                            task,
                            value ?? false,
                          );

                          await _loadTasks();
                        },
                      ),
                      onLongPress: () async {
                        await _taskController.deleteTask(task);
                        await _loadTasks();
                      },
                    );
                  },
                ),
    );
  }
}