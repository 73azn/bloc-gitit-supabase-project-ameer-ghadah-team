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
      appBar: AppBar(toolbarHeight: 50),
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
                spacing: 8,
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
                    onPressed: () {
                      MainUserUtils.uploadAvatar(context);
                    },
                    child: Text("change image"),
                  ),
                  Text(profile.fullName!.elegent()),
                  Text(profile.role.elegent()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
