import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:task_management/common/utils.dart';
import 'package:task_management/common/widgets/loading.dart';
import 'package:task_management/core/models/main_user/mainuser.dart';
import 'package:task_management/core/models/profile/profile_model.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

abstract class MainUserUtils {
  static final supabase = Supabase.instance.client;

  static Future<void> signOut(BuildContext context) async {
    Loading().show(context: context);
    await supabase.auth.signOut();
    context.go('/auth/login');
    GetIt.I.unregister<MainUser>();
    Loading().hide(context: context);
  }

  static Future<void> init(User user) async {
    try {
      ProfileModel profile = await getProfile(user);
      GetIt.I.registerSingleton<MainUser>(
        MainUser(profile: profile, tasks: []),
      );
      if (profile.role == "employee") {
        await getAssignedTasks(profile);
      } else if (profile.role == "manager") {
        await getAllTasks();
      } else {
        throw Exception("unautherized user");
      }
    } on Exception catch (e) {
      print(e.toString());
    }
  }

  static Future<void> getAssignedTasks(ProfileModel profile) async {
    final supa = await supabase
        .from("tasks")
        .select()
        .eq('assigned_to', profile.id);

    GetIt.I.get<MainUser>().tasks = supa
        .map((e) => TasksModel.fromJson(e))
        .toList();
  }

  static Future<void> getAllTasks() async {
    final supa = await supabase.from("tasks").select();

    GetIt.I.get<MainUser>().tasks = supa
        .map((e) => TasksModel.fromJson(e))
        .toList();
  }

  static Future<ProfileModel> getProfile(User user) async {
    final supa = await supabase.from("profiles").select().eq('id', user.id);
    return ProfileModel.fromJson(supa.first);
  }

  static Future<TasksModel> taskChecked(TasksModel task) async {
    switch (task.status) {
      case 'pending':
        return await acceptTask(task);
      case 'in_progress':
        return await doneTask(task);
    }

    return task;
  }

  static Future<TasksModel> acceptTask(TasksModel task) async {
    task.status = "in_progress";

    await supabase.from('tasks').update(task.toJson()).eq('id', task.id);
    return task;
  }

  static Future<TasksModel> doneTask(TasksModel task) async {
    task.status = "completed";

    await supabase.from('tasks').update(task.toJson()).eq('id', task.id);
    return task;
  }

  static Future<String?> uploadAvatar(BuildContext context) async {
    final picker = ImagePicker();

    final XFile? imageFile = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (imageFile == null) {
      return null;
    }

    try {
      Loading().show(context: context);
      final userId = supabase.auth.currentUser!.id;
      final String filePath = '$userId/avatar.png';

      await supabase.storage
          .from('avatars')
          .upload(
            filePath,
            File(imageFile.path),
            fileOptions: const FileOptions(cacheControl: '3600', upsert: true),
          );

      final String publicUrl = supabase.storage
          .from('avatars')
          .getPublicUrl(filePath);
      GetIt.I.get<MainUser>().profile.avatarUrl = publicUrl;
      await supabase
          .from('profiles')
          .update(GetIt.I.get<MainUser>().profile.toJson())
          .eq('id', GetIt.I.get<MainUser>().profile.id);
      Loading().hide(context: context);
      Utils.snackBar(
        context,
        "Image uploaded ✅\nMake user you re login to change the picture 👍🏻",
      );
      return publicUrl;
    } catch (e) {
      Loading().hide(context: context);
      Utils.snackBar(context, "Error uploading image: $e");

      return null;
    }
  }

  static Future<void> updateFullName(BuildContext context, String newName) async {
  final currentUser = GetIt.I.get<MainUser>().profile;

  try {
    Loading().show(context: context);

    await supabase
        .from('profiles')
        .update({'full_name': newName})
        .eq('id', currentUser.id);

    currentUser.fullName = newName;

    Loading().hide(context: context);
    Utils.snackBar(context, "Full name updated successfully ✅");
  } catch (e) {
    Loading().hide(context: context);
    Utils.snackBar(context, "Error updating name: $e");
  }
}


}
