import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:task_management/common/utils.dart';

class DueDateWidget extends StatelessWidget {
  const DueDateWidget({super.key, required this.dueDate});

  final String dueDate;

  @override
  Widget build(BuildContext context) {
    String date = Utils.dateFormater(dueDate);
    const Color color = Color.fromARGB(255, 215, 91, 149);
    return Row(
      spacing: 6,
      children: [
        Icon(CupertinoIcons.clock, size: 18, color: color),
        Text(date, style: TextStyle(fontSize: 14, color: color)),
      ],
    );
  }
}
