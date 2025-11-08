import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management/presenters/bloc/manager/bloc/manager_bloc.dart';
import 'package:task_management/views/manager/widgets/bottom_sheet.dart';
import 'package:task_management/views/manager/widgets/task_card.dart';

class ManagerScreen extends StatelessWidget {
  const ManagerScreen({super.key});

  void _showAddTaskSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF0F0F0),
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

          return Scaffold(
            backgroundColor: const Color(0xFFF0F0F0),
            appBar: AppBar(
              shadowColor: Colors.black,
              elevation: 4,
              backgroundColor: const Color(0xFFD6A99D),
              title: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFFFBF3D5),
                    backgroundImage: bloc.mainUser.profile.avatarUrl != null
                        ? NetworkImage(bloc.mainUser.profile.avatarUrl!)
                        : null,
                    child: bloc.mainUser.profile.avatarUrl == null
                        ? const Icon(Icons.person, color: Color(0xFF9CAFAA))
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Hello!",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF4C4C4C),
                        ),
                      ),
                      Text(
                        bloc.mainUser.profile.fullName!,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF384937),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            body: BlocBuilder<ManagerBloc, ManagerState>(
              builder: (context, state) {
                if (state is TaskLoadedState) {
                  final urgentTasks = state.tasks
                      .where((task) => task.priority.toLowerCase() == 'urgent')
                      .toList();

                  final completedTasks = state.tasks
                      .where((task) => task.status.toLowerCase() == 'completed')
                      .toList();

                  double completionPercentage = 0;
                  if (state.tasks.isNotEmpty) {
                    completionPercentage =
                        (completedTasks.length / state.tasks.length) * 100;
                  }

                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        const Text(
                          "All Tasks",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Completion rectangle
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD6A99D),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Completed Tasks",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white70,
                                ),
                              ),
                              const SizedBox(height: 8),
                              LinearProgressIndicator(
                                value: completionPercentage / 100,
                                color: Colors.white,
                                backgroundColor: Colors.white24,
                                minHeight: 12,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "${completionPercentage.toStringAsFixed(0)}% Completed",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton(
                                  onPressed: () {
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(
                                    //     builder: (_) =>
                                    //         AllTasksScreen(tasks: state.tasks),
                                    //   ),
                                    // );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                  ),
                                  child: const Text(
                                    "All Tasks",
                                    style: TextStyle(color: Colors.black87),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Urgent Tasks Header
                        const Text(
                          "Urgent Tasks",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Urgent Tasks List
                        Expanded(
                          child: urgentTasks.isEmpty
                              ? const Center(
                                  child: Text(
                                    "No urgent tasks yet.",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.grey,
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: urgentTasks.length,
                                  itemBuilder: (context, index) {
                                    final task = urgentTasks[index];
                                    return TaskCard(task: task);
                                  },
                                ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is TaskLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                }

                return const SizedBox.shrink();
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
          );
        },
      ),
    );
  }
}
