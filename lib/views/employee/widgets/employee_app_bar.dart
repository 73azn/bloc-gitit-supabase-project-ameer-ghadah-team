import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_management/presenters/bloc/employee/employee_bloc.dart';

class EmployeeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EmployeeAppBar({super.key, required this.bloc});

  final EmployeeBloc bloc;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      shadowColor: Colors.black,
      elevation: 4,
      scrolledUnderElevation: 4,
      title: Row(
        spacing: 16,
        children: [
          CircleAvatar(radius: 24, child: Icon(Icons.person)),
          Column(
            children: [
              Text("Hello!", style: TextStyle(fontSize: 16)),
              Text(
                bloc.mainUser.profile.fullName!,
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
    );
  }

  @override
  Size get preferredSize => Size(100, 70);
}
