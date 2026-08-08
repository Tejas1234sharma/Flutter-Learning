import 'package:flutter/material.dart';
import 'package:todo_app/controller/task_controller.dart';

class AddTask extends StatefulWidget {
  final TaskController taskController;

  const AddTask({
    super.key,
    required this.taskController,
  });

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  final TextEditingController _textEditingController = TextEditingController();

  Future<void> _saveTask() async {
    final title = _textEditingController.text.trim();

    if (title.isEmpty) {
      return;
    }

    await widget.taskController.addTask(title);

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _textEditingController,
              decoration: const InputDecoration(
                labelText: 'Task Title',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: _saveTask,
              child: const Text('Add Task'),
            ),
          ],
        ),
      ),
    );
  }
}