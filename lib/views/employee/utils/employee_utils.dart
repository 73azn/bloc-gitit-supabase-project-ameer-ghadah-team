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
        backgroundColor: Color(0xFFF0F0F0),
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
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(12),
                            ),
                          ),
                          elevation: 1,
                          overlayColor: Colors.transparent,
                        ),
                        onPressed: function,
                        child: Text(
                          task.status == 'pending' ? 'accept' : 'done',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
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
