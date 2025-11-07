import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:task_management/common/utils.dart';

class DueDateWidget extends StatelessWidget {
  const DueDateWidget({super.key, required this.dueDate});

  final String dueDate;

  @override
  Widget build(BuildContext context) {
    String date = Utils.dateFormater(dueDate);
    return Row(
      spacing: 6,
      children: [
        Icon(CupertinoIcons.clock, size: 16, color: Color(0xFFAB94FF)),
        Text(date, style: TextStyle(fontSize: 12, color: Color(0xFFAB94FF))),
      ],
    );
  }
}
