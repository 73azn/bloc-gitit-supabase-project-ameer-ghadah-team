import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';
import 'package:task_management/presenters/bloc/manager/bloc/manager_bloc.dart';
import 'package:task_management/views/manager/widgets/all_tasks_card.dart';
import 'package:task_management/views/manager/widgets/bottom_sheet.dart';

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
