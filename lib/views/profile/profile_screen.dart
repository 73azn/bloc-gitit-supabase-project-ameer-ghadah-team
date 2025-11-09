// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:task_management/common/extentions/string_extention.dart';
import 'package:task_management/common/main_user_utils.dart';
import 'package:task_management/core/models/profile/profile_model.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileModel profile;
  const ProfileScreen(this.profile, {super.key});

  @override
  Widget build(BuildContext context) {
    String? image = profile.avatarUrl;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F0),
      appBar: const ProfileAppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            width: 300,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  spreadRadius: 0.2,
                  blurRadius: 8,
                  color: Color.fromARGB(86, 0, 0, 0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Hero(
                  tag: profile.id,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: image != null ? NetworkImage(image) : null,
                    child: image == null
                        ? const Icon(Icons.person, size: 50)
                        : null,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => MainUserUtils.uploadAvatar(context),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 1,
                    backgroundColor: Colors.grey[200],
                    foregroundColor: Colors.black,
                  ),
                  child: Text("Change Image".elegent()),
                ),
                const SizedBox(height: 20),

                // Full Name Container
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          profile.fullName?.elegent() ?? "No Name",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      if (profile.role == 'manager')
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            final controller = TextEditingController(
                              text: profile.fullName?.elegent() ?? '',
                            );
                            final newName = await showDialog<String>(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  backgroundColor: Color(0xFFF0F0F0),
                                  title: const Text("Edit Full Name"),
                                  content: TextField(
                                    controller: controller,
                                    decoration: const InputDecoration(
                                      hintText: "Enter new full name",
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text(
                                        "Cancel",
                                        style: TextStyle(
                                          color: Color(0xFFD6A99D),
                                        ),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(
                                        context,
                                        controller.text,
                                      ),
                                      child: const Text(
                                        "Update",
                                        style: TextStyle(
                                          color: Color(0xFFD6A99D),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );

                            if (newName != null && newName.isNotEmpty) {
                              await MainUserUtils.updateFullName(
                                context,
                                newName,
                              );
                            }
                          },
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Role Container
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        "Role: ",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        profile.role.elegent(),
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ],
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
          onPressed: () async {
            final shouldLogout = await showDialog<bool>(
              context: context,
              builder: (context) {
                return AlertDialog(
                  backgroundColor: Color(0xFFF0F0F0),
                  title: const Text("Logout Confirmation"),
                  content: const Text("Are you sure you want to logout?"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Color(0xFFD6A99D)),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text(
                        "Logout",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                );
              },
            );

            if (shouldLogout == true) {
              await MainUserUtils.signOut(context);
            }
          },
          icon: const Icon(Icons.logout),
          color: Colors.red,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(50);
}
