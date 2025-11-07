import 'package:flutter/material.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

class PriorityWidget extends StatelessWidget {
  PriorityWidget({super.key, required this.task});

  final List<String> _lowMed = ['low', 'medium'];

  final TasksModel task;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      decoration: BoxDecoration(
        border: Border.all(
          color: _lowMed.contains(task.priority)
              //under progress
              ? (task.status == 'low'
                    ? const Color.fromARGB(255, 80, 158, 207)
                    : const Color.fromARGB(255, 152, 203, 93))
              //completed or canceled
              : (task.status == 'high'
                    ? const Color.fromARGB(255, 181, 183, 72)
                    : const Color.fromARGB(255, 225, 73, 73)),
        ),
        borderRadius: BorderRadius.all(Radius.circular(8)),
        color: _lowMed  .contains(task.priority)
            //under progress
            ? (task.priority == 'low'
                  ? const Color.fromARGB(255, 236, 203, 104)
                  : Colors.blueAccent)
            //completed or canceled
            : (task.priority == 'high'
                  ? const Color.fromARGB(255, 89, 146, 91)
                  : const Color.fromARGB(255, 200, 95, 95)),
      ),
      child: Text(task.priority),
    );
  }
}
