import 'package:flutter/material.dart';

class TaskWidget extends StatelessWidget {
  const TaskWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        boxShadow: [BoxShadow(blurRadius: 1, spreadRadius: 0.3)],
        borderRadius: BorderRadius.all(Radius.circular(18)),
      ),
      width: 331,
      height: 94,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("title", style: TextStyle(fontSize: 18)),
          Text("dec", style: TextStyle(fontSize: 18)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("time"), Text("state")],
          ),
        ],
      ),
    );
  }
}
