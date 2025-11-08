import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';
import 'package:task_management/presenters/bloc/manager/bloc/manager_bloc.dart';
import 'package:task_management/views/manager/widgets/all_tasks_card.dart';
import 'package:task_management/views/manager/widgets/bottom_sheet.dart';
import 'package:task_management/views/manager/widgets/task_card.dart';

class AllTasksScreen extends StatelessWidget {
  final List<TasksModel> tasks;

  const AllTasksScreen({super.key, required this.tasks});

  void _showAddTaskSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF0F0F0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => BlocProvider.value(
        value: context.read<ManagerBloc>(),
        child: const AddTaskBottomSheet(),
      ),
    );
  }

  void _showEditTaskDialog(BuildContext context, TasksModel task) {
    final titleController = TextEditingController(text: task.title);
    final descController = TextEditingController(text: task.description);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final updatedTask = task.copyWith(
                title: titleController.text,
                description: descController.text,
              );
              context.read<ManagerBloc>().add(UpdateTaskEvent(updatedTask));
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, String taskId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<ManagerBloc>().add(DeleteTaskEvent(taskId));
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: context.read<ManagerBloc>(),
      child: Scaffold(
        backgroundColor: Color(0xFFF0F0F0),
        appBar: AppBar(
          title: const Text('All Tasks'),
          backgroundColor: const Color(0xFFD6A99D),
        ),
        body: BlocBuilder<ManagerBloc, ManagerState>(
          builder: (context, state) {
            final taskList = (state is TaskLoadedState) ? state.tasks : tasks;

            if (state is TaskLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (taskList.isEmpty) {
              return const Center(
                child: Text(
                  'No tasks available.',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: taskList.length,
              itemBuilder: (context, index) {
                final task = taskList[index];
                return Stack(
                  children: [
                    AllTasksCard(task: task),
                    // Positioned(
                    //   top: 8,
                    //   right: 8,
                    //   child: Row(
                    //     children: [
                    //       IconButton(
                    //         icon: const Icon(Icons.edit, color: Colors.grey),
                    //         onPressed: () => _showEditTaskDialog(context, task),
                    //       ),
                    //       IconButton(
                    //         icon: const Icon(Icons.delete, color: Colors.grey),
                    //         onPressed: () => _confirmDelete(context, task.id),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                  ],
                );
              },
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddTaskSheet(context),
          backgroundColor: const Color(0xFF9CAFAA),
          label: const Text(
            "Add Task",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          icon: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}
