import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management/presenters/bloc/manager/bloc/manager_bloc.dart';
import 'package:task_management/views/manager/widgets/addemployee_bottomsheet.dart';

class ManageEmployeesScreen extends StatelessWidget {
  const ManageEmployeesScreen({super.key});

  void _showAddEmployeeSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF0F0F0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => AddEmployeeBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ManagerBloc>();

    return Scaffold(
      backgroundColor: Color(0xFFF0F0F0),
      appBar: AppBar(
        title: const Text("Manage Employees"),
        backgroundColor: const Color(0xFFD6A99D),
      ),
      body: BlocBuilder<ManagerBloc, ManagerState>(
        builder: (context, state) {
          if (state is TaskLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is TaskLoadedState) {
            final tasks = state.tasks;

            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: bloc.employees.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final employee = bloc.employees[index];

                final employeeTasks = tasks
                    .where((t) => t.assignedTo == employee.id)
                    .toList();

                double completionPercentage = 0;
                if (employeeTasks.isNotEmpty) {
                  final completedTasks = employeeTasks
                      .where((t) => t.status.toLowerCase() == 'completed')
                      .length;
                  completionPercentage =
                      (completedTasks / employeeTasks.length) * 100;
                }

                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF5F2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundImage: employee.avatarUrl != null
                                ? NetworkImage(employee.avatarUrl!)
                                : null,
                            child: employee.avatarUrl == null
                                ? const Icon(Icons.person, color: Colors.grey)
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                employee.fullName ?? "Unknown",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                employee.role,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            "${completionPercentage.toStringAsFixed(0)}%",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEmployeeSheet(context),
        backgroundColor: const Color(0xFF9CAFAA),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Add Employee",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
