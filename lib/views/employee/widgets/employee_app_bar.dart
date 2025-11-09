import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management/common/extentions/string_extention.dart';
import 'package:task_management/presenters/bloc/employee/employee_bloc.dart';
import 'package:task_management/views/profile/profile_screen.dart';

class EmployeeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EmployeeAppBar({super.key, required this.bloc});

  final EmployeeBloc bloc;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFD6A99D),
      shadowColor: Colors.black,
      elevation: 4,
      title: Row(
        spacing: 16,
        children: [
          GestureDetector(
            onTap: () {
              context.push('/profile', extra: bloc.mainUser.profile);
            },
            child: BlocBuilder<EmployeeBloc, EmployeeState>(
              builder: (context, state) {
                String? image = bloc.mainUser.profile.avatarUrl;
                return Hero(
                  tag: bloc.mainUser.profile.id,
                  child: image == null
                      ? CircleAvatar(radius: 24, child: Icon(Icons.person))
                      : CircleAvatar(
                          radius: 24,
                          backgroundImage: NetworkImage(image),
                        ),
                );
              },
            ),
          ),
          Column(
            children: [
              Text("Hello!", style: TextStyle(fontSize: 16)),
              Text(
                bloc.mainUser.profile.fullName!.elegent(),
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
