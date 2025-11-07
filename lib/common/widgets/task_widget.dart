import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_management/common/utils.dart';
import 'package:task_management/common/widgets/priority_widget.dart';
import 'package:task_management/common/widgets/status_widget.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

class TaskWidget extends StatelessWidget {
  TasksModel task;
  TaskWidget({super.key, required this.task});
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 110),
                child: Text(
                  overflow: TextOverflow.ellipsis,
                  task.title,
                  style: TextStyle(fontSize: 16, color: Color(0xFF6E6A7C)),
                ),
              ),

              PriorityWidget(task: task),
            ],
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 200),
            child: Text(
              overflow: TextOverflow.ellipsis,
              task.description,
              style: TextStyle(fontSize: 18),
            ),
          ),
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
              StatusWidget(task: task),
            ],
          ),
        ],
      ),
    );
  }
}
