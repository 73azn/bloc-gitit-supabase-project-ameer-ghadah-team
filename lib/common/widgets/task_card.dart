import 'package:flutter/material.dart';
import 'package:task_management/common/extentions/string_extention.dart';
import 'package:task_management/common/widgets/duedate_widget.dart';
import 'package:task_management/common/widgets/priority_widget.dart';
import 'package:task_management/common/widgets/status_widget.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

class TaskCard extends StatelessWidget {
  final TasksModel task;
  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF5F2),
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title.elegent(),
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF384937),
                    ),
                  ),
                  const SizedBox(height: 8),
                  DueDateWidget(dueDate: task.dueDate),
                  const SizedBox(height: 6),
                  if (task.description.isNotEmpty)
                    Text(
                      task.description,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF4C4C4C),
                      ),
                    ),
                ],
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                StatusWidget(task: task),
                const SizedBox(height: 8),
                PriorityWidget(task: task),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
