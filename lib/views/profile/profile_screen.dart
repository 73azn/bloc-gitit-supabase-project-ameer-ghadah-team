// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_management/common/extentions/string_extention.dart';
import 'package:task_management/common/main_user_utils.dart';

import 'package:task_management/core/models/profile/profile_model.dart';

class ProfileScreen extends StatelessWidget {
  ProfileModel profile;
  ProfileScreen(this.profile, {super.key});
  @override
  Widget build(BuildContext context) {
    String? image = profile.avatarUrl;
    return Scaffold(
      backgroundColor: Color(0xFFF0F0F0),
      appBar: ProfileAppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            width: 250,
            height: 400,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  spreadRadius: 0.2,
                  blurRadius: 8,
                  color: const Color.fromARGB(86, 0, 0, 0),
                ),
              ],
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(26.0),
              child: Column(
                spacing: 16,
                children: [
                  Hero(
                    tag: profile.id,
                    child: image == null
                        ? CircleAvatar(radius: 42, child: Icon(Icons.person))
                        : CircleAvatar(
                            radius: 42,
                            backgroundImage: NetworkImage(image),
                          ),
                  ),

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
                    onPressed: () {
                      MainUserUtils.uploadAvatar(context);
                    },
                    child: Text(
                      "change image".elegent(),
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text("Full Name: ${profile.fullName!.elegent()}"),
                  Text("Position: ${profile.role.elegent()}"),
                  if (profile.role == 'manager') ...[
                    ElevatedButton(
                      onPressed: () {},
                      child: Text("Edit Full Name"),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ProfileAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFD6A99D),
      elevation: 4,
      shadowColor: Colors.black,
      actions: [
        IconButton(
          onPressed: () {
            MainUserUtils.signOut(context);
          },
          icon: Icon(Icons.logout),
          color: Colors.red,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size(100, 40);
}
