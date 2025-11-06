import 'package:flutter/material.dart';

class ImportantTaskWidget extends StatelessWidget {
  String name;
  String desc;

  ImportantTaskWidget({super.key, required this.name, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 202,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      height: 116,
      decoration: BoxDecoration(
        color: Color(0xFFD6DAC8),
        borderRadius: BorderRadius.all(Radius.circular(18)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Text(name, style: TextStyle(color: Color(0xFF6E6A7C))),
                Text(
                  desc,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          CircleAvatar(
            backgroundColor: Color(0xfffffffff),
            child: Icon(Icons.label_important, color: Color(0xFF0087FF)),
          ),
        ],
      ),
    );
  }
}
