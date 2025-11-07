import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';
import 'package:task_management/presenters/bloc/manager/bloc/manager_bloc.dart';
import 'package:task_management/views/manager/widgets/bottom_sheet.dart';

class ManagerScreen extends StatelessWidget {
  const ManagerScreen({super.key});

  void _showAddTaskSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const AddTaskBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ManagerBloc()..add(LoadTasksEvent()),
      child: Builder(
        builder: (context) {
          final bloc = context.read<ManagerBloc>();
          final manager = bloc.mainUser.profile;

          return Scaffold(
            backgroundColor: const Color(0xFFEEEEEE),
            appBar: AppBar(
              backgroundColor: const Color(0xFFEEEEEE),
              elevation: 0,
              title: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFFFBF3D5),
                    backgroundImage: manager.avatarUrl != null
                        ? NetworkImage(manager.avatarUrl!)
                        : null,
                    child: manager.avatarUrl == null
                        ? const Icon(Icons.person, color: Color(0xFFA2AF9B))
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Hello!", style: TextStyle(fontSize: 16)),
                      Text(
                        manager.fullName ?? "Manager",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            body: BlocBuilder<ManagerBloc, ManagerState>(
              builder: (context, state) {
                if (state is TaskLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is TaskLoadedState) {
                  final tasks = state.tasks;

                  if (tasks.isEmpty) {
                    return const Center(
                      child: Text(
                        "No tasks yet.\nPress + to add one.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return _TaskCard(task: task);
                    },
                  );
                } else if (state is TaskErrorState) {
                  return Center(
                    child: Text(
                      "Error: ${state.msg}",
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),

            floatingActionButton: FloatingActionButton.extended(
              onPressed: () => _showAddTaskSheet(context),
              backgroundColor: Colors.blue,
              label: const Text("Add Task"),
              icon: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final TasksModel task;
  const _TaskCard({required this.task});

  Color _priorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'urgent':
        return Colors.redAccent;
      case 'high':
        return Colors.orangeAccent;
      case 'medium':
        return Colors.amber;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _priorityColor(task.priority);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        title: Text(
          task.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Due: ${task.dueDate}"),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: Text(
            task.priority,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
