import 'package:flutter/material.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import 'package:task_management/common/widgets/task_widget.dart';
import 'package:task_management/core/models/main_user/mainuser.dart';
import 'package:task_management/core/models/profile/profile_model.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';
import 'package:task_management/views/employee/widgets/important_task_widget.dart';

final _showOnly = ['pending', 'in_progress'];
final _finishedOnly = ['completed', 'cancelled'];

class EmployeeScreen extends StatelessWidget {
  MainUser mainUser;
  EmployeeScreen({super.key, required this.mainUser});

  @override
  Widget build(BuildContext context) {
    //this might be removed after the bloc
    //}{}{}{}{}{}{}{}{screen items structure}{}{}{}{}{}{}{}{}{}{
    List<TasksModel> importantTasks = mainUser.tasks
        .where((e) => e.priority == 'urgent' && _showOnly.contains(e.status))
        .toList();

    List<TasksModel> otherTasks = mainUser.tasks
        .where((e) => _showOnly.contains(e.status))
        .toList();
    List<TasksModel> completed = mainUser.tasks
        .where((element) => _finishedOnly.contains(element.status))
        .toList();
    double percent = completed.length / mainUser.tasks.length;
    //}{}{}{}{}{}{}{}{screen items structure}{}{}{}{}{}{}{}{}{}{
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 16,
          children: [
            CircleAvatar(radius: 24, child: Icon(Icons.person)),
            Column(
              children: [
                Text("Hello!", style: TextStyle(fontSize: 16)),
                Text(
                  mainUser.profile.fullName!,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xFF5F33E1),
                borderRadius: BorderRadius.all(Radius.circular(28)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Row(
                spacing: 28,
                children: [
                  Column(
                    spacing: 28,
                    children: [
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: 100,
                          maxHeight: 80,
                        ),
                        child: Text(
                          "overall task",
                          overflow: TextOverflow.clip,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                            color: Color(0xFFEEE9FF),
                          ),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(12),
                            ),
                          ),
                          elevation: 0,
                          overlayColor: Colors.transparent,
                        ),
                        onPressed: () {},
                        child: Text(
                          "view tasks",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(),
                  Stack(
                    children: [
                      CircularPercentIndicator(
                        progressColor: Color(0xFFEEE9FF),
                        backgroundColor: Color(0x4CEEE9FF),
                        lineWidth: 10,
                        circularStrokeCap: CircularStrokeCap.round,
                        radius: 44,
                        percent: percent / 100,
                        reverse: true,
                        center: Text(
                          "${percent}%",
                          style: TextStyle(
                            color: Color(0xFFEEE9FF),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              "Important tasks",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(
            height: 100,
            child: importantTasks.isEmpty
                ? Text("look at other tasks")
                : ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (BuildContext context, int index) {
                      return ImportantTaskWidget(
                        name: importantTasks[index].title,
                        desc: importantTasks[index].description,
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: 16);
                    },
                    itemCount: importantTasks.length,
                  ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              "All tasks",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemBuilder: (context, index) {
                return ImportantTaskWidget(
                  name: otherTasks[index].title,
                  desc: otherTasks[index].title,
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: 16);
              },
              itemCount: otherTasks.length,
            ),
          ),
        ],
      ),
    );
  }
}
