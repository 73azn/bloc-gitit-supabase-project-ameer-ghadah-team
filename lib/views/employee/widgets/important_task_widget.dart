import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_management/common/extentions/string_extention.dart';
import 'package:task_management/common/widgets/duedate_widget.dart';
import 'package:task_management/common/widgets/status_widget.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

class ImportantTaskWidget extends StatelessWidget {
  TasksModel task;
  ImportantTaskWidget({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 312,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      height: 120,
      decoration: BoxDecoration(
        color: Color(0xFFD6DAC8),
        borderRadius: BorderRadius.all(Radius.circular(18)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 150),
                  child: Text(
                    overflow: TextOverflow.ellipsis,
                    task.title.elegent(),
                    style: TextStyle(color: Color(0xFF6E6A7C)),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 150),
                      child: Text(
                        task.description,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    CircleAvatar(
                      backgroundColor: Color(0xfffffffff),
                      child: Icon(
                        Icons.label_important,
                        color: Color(0xFF0087FF),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DueDateWidget(dueDate: task.dueDate),
                    StatusWidget(task: task),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
