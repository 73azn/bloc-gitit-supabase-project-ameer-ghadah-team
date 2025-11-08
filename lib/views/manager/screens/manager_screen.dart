import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management/common/shimmers/shimmers.dart';
import 'package:task_management/presenters/bloc/manager/bloc/manager_bloc.dart';
import 'package:task_management/views/manager/screens/all_tasks.dart';
import 'package:task_management/views/manager/screens/manage_employee_screen.dart';
import 'package:task_management/views/manager/widgets/bottom_sheet.dart';
import 'package:task_management/common/widgets/task_card.dart';

class ManagerScreen extends StatelessWidget {
  const ManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ManagerBloc>();

    bloc.add(LoadTasksEvent());
    //bloc.add(LoadEmployeesEvent());

    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F0),
      appBar: AppBar(
        shadowColor: Colors.black,
        elevation: 4,
        backgroundColor: const Color(0xFFD6A99D),
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                context.push('/profile', extra: bloc.mainUser.profile);
              },
              child: Hero(
                tag: bloc.mainUser.profile.id,
                child: CircleAvatar(
                  radius: 24,
                  backgroundColor: const Color(0xFFFBF3D5),
                  backgroundImage: bloc.mainUser.profile.avatarUrl != null
                      ? NetworkImage(bloc.mainUser.profile.avatarUrl!)
                      : null,
                  child: bloc.mainUser.profile.avatarUrl == null
                      ? const Icon(Icons.person, color: Color(0xFF9CAFAA))
                      : null,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Hello!",
                  style: TextStyle(fontSize: 16, color: Color(0xFF4C4C4C)),
                ),
                Text(
                  bloc.mainUser.profile.fullName ?? "",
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
          if (state is TaskLoadingState) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "All Tasks",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 188,
                    padding: const EdgeInsets.all(16),
                    width: double.infinity,
                    child: headersShimmer(),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "All Employees",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 224,
                    padding: const EdgeInsets.all(16),
                    child: headersShimmer(),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "Urgent Tasks",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Column(children: [taskShimmer()]),
                ],
              ),
            );
          }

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

            return RefreshIndicator(
              onRefresh: () async {
                bloc.add(LoadingManagerEvent());
              },
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "All Tasks",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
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
                                context.push(
                                  '/manager/alltasks',
                                  extra: state.tasks,
                                );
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

                    const Text(
                      "All Employees",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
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
                          SizedBox(
                            height: 100,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: bloc.employees.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (context, index) {
                                final employee = bloc.employees[index];
                                final employeeTasks = state.tasks
                                    .where((t) => t.assignedTo == employee.id)
                                    .toList();
                                double employeeCompletion = 0;
                                if (employeeTasks.isNotEmpty) {
                                  final doneTasks = employeeTasks
                                      .where(
                                        (t) =>
                                            t.status.toLowerCase() ==
                                            'completed',
                                      )
                                      .length;
                                  employeeCompletion =
                                      (doneTasks / employeeTasks.length) * 100;
                                }

                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Stack(
                                      alignment: Alignment.bottomRight,
                                      children: [
                                        CircleAvatar(
                                          radius: 32,
                                          backgroundColor: Colors.grey[300],
                                          backgroundImage:
                                              employee.avatarUrl != null
                                              ? NetworkImage(
                                                  employee.avatarUrl!,
                                                )
                                              : null,
                                          child: employee.avatarUrl == null
                                              ? const Icon(
                                                  Icons.person,
                                                  color: Colors.grey,
                                                )
                                              : null,
                                        ),
                                        if (employeeTasks.isNotEmpty)
                                          CircleAvatar(
                                            radius: 10,
                                            backgroundColor: Colors.green,
                                            child: Text(
                                              "${employeeCompletion.toStringAsFixed(0)}%",
                                              style: const TextStyle(
                                                fontSize: 10,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      employee.fullName ?? "Unknown",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton(
                              onPressed: () {
                                context.push('/manager/employees');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                              ),
                              child: const Text(
                                "Manage Employees",
                                style: TextStyle(color: Colors.black87),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Urgent Tasks",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
                    urgentTasks.isEmpty
                        ? const Center(
                            child: Text(
                              "No urgent tasks yet.",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey,
                              ),
                            ),
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: urgentTasks.length,
                            itemBuilder: (context, index) {
                              final task = urgentTasks[index];
                              return TaskCard(task: task);
                            },
                          ),
                  ],
                ),
              ),
            );
          }

          return const SizedBox(height: 30);
        },
      ),
    );
  }
}
