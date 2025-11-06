import 'package:flutter/material.dart';

class ManagerScreen extends StatelessWidget {
  const ManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEEEE),
      appBar: AppBar(
        backgroundColor: Color(0xFFEEEEEE),
        title: Row(
          spacing: 10,
          children: [
            CircleAvatar(
              backgroundColor: Color(0xFFFBF3D5),
              radius: 24,
              child: Icon(Icons.person, color: Color(0xFFA2AF9B)),
            ),
            Column(
              children: [
                Text("Hello", style: TextStyle(fontSize: 16)),
                Text(
                  "manager",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
