import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:task_management/core/models/main_user/mainuser.dart';
import 'package:task_management/core/models/profile/profile_model.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

abstract class MainUserUtils {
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
      print(e);
    }
  }

  static Future<void> getAssignedTasks(ProfileModel profile) async {
    final supa = await Supabase.instance.client
        .from("tasks")
        .select()
        .eq('assigned_to', profile.id);

    GetIt.I.get<MainUser>().tasks = supa
        .map((e) => TasksModel.fromJson(e))
        .toList();
  }

  static Future<void> getAllTasks() async {
    final supa = await Supabase.instance.client.from("tasks").select();

    GetIt.I.get<MainUser>().tasks = supa
        .map((e) => TasksModel.fromJson(e))
        .toList();
  }

  static Future<ProfileModel> getProfile(User user) async {
    final supa = await Supabase.instance.client
        .from("profiles")
        .select()
        .eq('id', user.id);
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

    await Supabase.instance.client
        .from('tasks')
        .update(task.toJson())
        .eq('id', task.id);
    return task;
  }

  static Future<TasksModel> doneTask(TasksModel task) async {
    task.status = "completed";

    await Supabase.instance.client
        .from('tasks')
        .update(task.toJson())
        .eq('id', task.id);
    return task;
  }
}
