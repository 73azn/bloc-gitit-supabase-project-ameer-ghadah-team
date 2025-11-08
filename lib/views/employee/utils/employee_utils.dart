import 'package:flutter/material.dart';
import 'package:task_management/common/widgets/duedate_widget.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

Future<dynamic> simpleTaskAction(
  void Function() function,
  BuildContext context,
  TasksModel task,
) async {
  return showDialog(
    context: context,
    builder: (builder) {
      return Dialog(
        child: SafeArea(
          child: SizedBox(
            width: 400,
            height: 300,
            child: Column(
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(minWidth: 200),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Text(
                      overflow: TextOverflow.ellipsis,
                      task.title,
                      style: TextStyle(fontSize: 24),
                    ),
                  ),
                ),
                Divider(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      task.description,
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                Divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      DueDateWidget(dueDate: task.dueDate),
                      ElevatedButton(
                        onPressed: function,
                        child: Text(
                          task.status == 'pending' ? 'accept' : 'done',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
