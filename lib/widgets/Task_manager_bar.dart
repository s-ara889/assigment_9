import 'package:flutter/material.dart';

class TaskManagerBar extends StatelessWidget {
  const TaskManagerBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Task',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          TextSpan(
            text: 'Manager',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orangeAccent,
            ),
          ),
        ],
      ),
    )
    );
  }
}