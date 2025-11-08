import 'package:flutter/material.dart';
import 'package:task_management/common/extentions/string_extention.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

class StatusWidget extends StatelessWidget {
  StatusWidget({super.key, required this.task});

  final List<String> _in_Progress = ['pending', 'in_progress'];

  final TasksModel task;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      decoration: BoxDecoration(
        border: Border.all(
          color: _in_Progress.contains(task.status)
              //under progress
              ? (task.status == 'pending'
                    ? const Color.fromARGB(255, 176, 146, 55)
                    : const Color.fromARGB(255, 26, 78, 168))
              //completed or canceled
              : (task.status == 'completed'
                    ? const Color.fromARGB(255, 80, 170, 83)
                    : const Color.fromARGB(255, 196, 69, 69)),
        ),
        borderRadius: BorderRadius.all(Radius.circular(8)),
        color: _in_Progress.contains(task.status)
            //under progress
            ? (task.status == 'pending'
                  ? const Color.fromARGB(255, 236, 203, 104)
                  : Colors.blueAccent)
            //completed or canceled
            : (task.status == 'completed'
                  ? const Color.fromARGB(255, 89, 146, 91)
                  : const Color.fromARGB(255, 200, 95, 95)),
      ),
      child: Text(task.status.elegent()),
    );
  }
}
