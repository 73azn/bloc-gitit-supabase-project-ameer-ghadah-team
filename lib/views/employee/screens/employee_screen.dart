import 'package:flutter/material.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import 'package:task_management/common/widgets/task_widget.dart';
import 'package:task_management/views/employee/widgets/important_task_widget.dart';

class EmployeeScreen extends StatelessWidget {
  const EmployeeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEEEE),
      appBar: AppBar(
        backgroundColor: Color(0xFFEEEEEE),
        title: Row(
          spacing: 16,
          children: [
            CircleAvatar(
              backgroundColor: Color(0xFFFBF3D5),
              radius: 24,
              child: Icon(Icons.person, color: Color(0xFFA2AF9B)),
            ),
            Column(
              children: [
                Text("Hello!", style: TextStyle(fontSize: 16)),
                Text(
                  "user",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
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
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xFF777C6D),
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
                        percent: 0.85,
                        reverse: true,
                        center: Text(
                          "85%",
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              "Important tasks",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(
            height: 100,

            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemBuilder: (BuildContext context, int index) {
                return SizedBox(width: 16);
              },
              separatorBuilder: (BuildContext context, int index) {
                return ImportantTaskWidget(
                  name: "name",
                  desc: "desccccccccccccccccccccccccccc",
                );
              },
              itemCount: 5,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              "All tasks",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemBuilder: (context, index) {
                return TaskWidget();
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: 16);
              },
              itemCount: 100,
            ),
          ),
        ],
      ),
    );
  }
}
