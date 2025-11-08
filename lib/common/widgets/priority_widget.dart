import 'package:flutter/material.dart';
import 'package:task_management/common/extentions/string_extention.dart';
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
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.all(Radius.circular(8)),
        color: _lowMed.contains(task.priority)
            //under progress
            ? (task.priority == 'low'
                  ? const Color(0xFF31694E)
                  : const Color(0xFF1B56FD))
            //completed or canceled
            : (task.priority == 'high'
                  // ? const Color.fromARGB(255, 231, 166, 52)
                  ? const Color(0xFFE9A319)
                  : const Color(0xFFA72703)),
      ),
      child: Text(
        task.priority.elegent(),
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}
