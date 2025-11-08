import 'package:flutter/material.dart';
import 'package:task_management/common/widgets/duedate_widget.dart';
import 'package:task_management/common/widgets/priority_widget.dart';
import 'package:task_management/common/widgets/status_widget.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management/presenters/bloc/manager/bloc/manager_bloc.dart';

class AllTasksCard extends StatelessWidget {
  final TasksModel task;

  const AllTasksCard({super.key, required this.task});

  void _showEditDialog(BuildContext context) {
    final titleController = TextEditingController(text: task.title);
    final descController = TextEditingController(text: task.description);

    final statusOptions = {
      'Pending': 'pending',
      'In Progress': 'in_progress',
      'Completed': 'completed',
      'Cancelled': 'cancelled',
    };

    final priorityOptions = {
      'Low': 'low',
      'Medium': 'medium',
      'High': 'high',
      'Urgent': 'urgent',
    };

    String statusLabel = statusOptions.entries
        .firstWhere(
          (entry) => entry.value == task.status,
          orElse: () => statusOptions.entries.first,
        )
        .key;

    String priorityLabel = priorityOptions.entries
        .firstWhere(
          (entry) => entry.value == task.priority.toLowerCase(),
          orElse: () => priorityOptions.entries.first,
        )
        .key;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Task'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: descController,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: statusLabel,
                items: statusOptions.keys
                    .map(
                      (label) =>
                          DropdownMenuItem(value: label, child: Text(label)),
                    )
                    .toList(),
                onChanged: (val) => statusLabel = val ?? statusLabel,
                decoration: const InputDecoration(labelText: 'Status'),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: priorityLabel,
                items: priorityOptions.keys
                    .map(
                      (label) =>
                          DropdownMenuItem(value: label, child: Text(label)),
                    )
                    .toList(),
                onChanged: (val) => priorityLabel = val ?? priorityLabel,
                decoration: const InputDecoration(labelText: 'Priority'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final updatedTask = task.copyWith(
                title: titleController.text,
                description: descController.text,
                status: statusOptions[statusLabel] ?? 'panding',
                priority: priorityOptions[priorityLabel] ?? 'low',
              );
              context.read<ManagerBloc>().add(UpdateTaskEvent(updatedTask));
              Navigator.of(context, rootNavigator: true).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<ManagerBloc>().add(DeleteTaskEvent(task.id));
              Navigator.of(context, rootNavigator: true).pop();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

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
            // Task info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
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

            const SizedBox(width: 12),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.grey),
                      onPressed: () => _showEditDialog(context),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.grey),
                      onPressed: () => _confirmDelete(context),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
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
