import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_management/common/utils.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

class TaskWidget extends StatelessWidget {
  TasksModel task;
  TaskWidget({super.key, required this.task});
  final List<String> _in_Progress = ['pending', 'in_progress'];
  @override
  Widget build(BuildContext context) {
    String dueDate = Utils.dateFormater(task.dueDate);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.all(Radius.circular(18)),
      ),
      width: 331,
      height: 94,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            task.title,
            style: TextStyle(fontSize: 16, color: Color(0xFF6E6A7C)),
          ),
          Text(task.description, style: TextStyle(fontSize: 18)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                child: Row(
                  spacing: 6,
                  children: [
                    Icon(
                      CupertinoIcons.clock,
                      size: 16,
                      color: Color(0xFFAB94FF),
                    ),
                    Text(
                      dueDate,
                      style: TextStyle(fontSize: 12, color: Color(0xFFAB94FF)),
                    ),
                  ],
                ),
              ),
              Container(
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
                child: Text(task.status),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
