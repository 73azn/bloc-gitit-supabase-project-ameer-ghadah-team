import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

class TaskService {
  final client = Supabase.instance.client;
  final String table = 'tasks'; 

  Future<List<TasksModel>> fetchTasks() async {
    final response = await client.from(table).select('*');
    return (response as List)
        .map((e) => TasksModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

Future<TasksModel> addTask(TasksModel task) async {
  final response = await client
      .from('tasks')
      .insert(task.toJson())
      .select()
      .single(); 

  return TasksModel.fromJson(response);
}

  Future<void> updateTask(String id, Map<String, dynamic> data) async {
    await client.from(table).update(data).eq('id', id);
  }

  Future<void> deleteTask(String id) async {
    await client.from(table).delete().eq('id', id);
  }

  Future<void> updateTaskStatus(String id, String newStatus) async {
  await client
      .from(table)
      .update({'status': newStatus})
      .eq('id', id);
}

}
