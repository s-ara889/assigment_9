import 'package:flutter/material.dart';
import 'package:assigment_9/models/task.dart';

class TaskContainer extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onSeeDetails;

  const TaskContainer({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onSeeDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05), // softer shadow
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// LEFT SIDE (TEXT)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              GestureDetector(
                onTap: onSeeDetails,
                child: const Text(
                  "See Details",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.redAccent,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),


          Checkbox(
            value: task.isCompleted,
            onChanged: (value) => onToggle(),
            activeColor: Colors.deepPurple, // like screenshot
          ),
        ],
      ),
    );
  }
}