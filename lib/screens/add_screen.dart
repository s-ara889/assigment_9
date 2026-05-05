import 'package:flutter/material.dart';
import 'package:assigment_9/models/task.dart';
import 'dart:math';

class AddScreen extends StatefulWidget {
  final Function(Task) onTaskAdded;

  const AddScreen({super.key, required this.onTaskAdded});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final TextEditingController _titleController = TextEditingController();

  String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString() +
        Random().nextInt(1000).toString();
  }

  void addTask() {
    if (_titleController.text.isNotEmpty) {
      final newTask = Task(
        id: generateId(),
        title: _titleController.text,
      );

      widget.onTaskAdded(newTask);

      Navigator.pop(context);

      _titleController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Task")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Task Title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: addTask,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text("Add"),
            ),
          ],
        ),
      ),
    );
  }
}
