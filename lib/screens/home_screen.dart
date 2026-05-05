import 'package:flutter/material.dart';
import 'package:assigment_9/models/task.dart';
import 'package:assigment_9/widgets/TaskContainer.dart';

class HomeScreen extends StatelessWidget {
  final List<Task> tasks;
  final Function(String) onToggle;
  final Function(String) onUncomplete;

  const HomeScreen({
    super.key,
    required this.tasks,
    required this.onToggle,
    required this.onUncomplete,
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(
        child: Text(
          'No Tasks Yet',
          style: TextStyle(fontSize: 24, color: Colors.red),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return TaskContainer(
          task: tasks[index],
          onToggle: () => onToggle(tasks[index].id),
          onSeeDetails: () {},
        );
      },
    );
  }
}