import 'package:flutter/material.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management/presenters/bloc/manager/bloc/manager_bloc.dart';
import 'package:uuid/uuid.dart';

class AddTaskBottomSheet extends StatelessWidget {
  const AddTaskBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController deadlineController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    String? selectedEmployeeId;
    String selectedPriority = 'Low';
    String selectedStatus = 'pending';

    final List<String> priorities = ['Low', 'Medium', 'High', 'Urgent'];
    final List<String> statuses = [
      'pending',
      'in_progress',
      'completed',
      'cancelled',
    ];

    final bloc = context.read<ManagerBloc>();

    if (bloc.employees.isEmpty) {
      bloc.add(LoadEmployeesEvent());
    }

    void saveTask() {
      if (titleController.text.isEmpty ||
          selectedEmployeeId == null ||
          deadlineController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill all required fields')),
        );
        return;
      }

      final newTask = TasksModel(
        id: const Uuid().v4(),
        title: titleController.text,
        description: descriptionController.text,
        status: selectedStatus.toLowerCase(),
        priority: selectedPriority.toLowerCase(),
        dueDate: deadlineController.text,
        createdBy: bloc.mainUser.profile.id,
        assignedTo: selectedEmployeeId!,
        createdAt: DateTime.now().toIso8601String(),
      );

      bloc.add(AddTaskEvent(newTask));
      Navigator.pop(context);
    }

    return BlocBuilder<ManagerBloc, ManagerState>(
      builder: (context, state) {
        final employees = bloc.employees;

        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 5,
                    width: 60,
                    margin: const EdgeInsets.only(bottom: 15),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const Text(
                  "Add New Task",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    labelText: "Title",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                const Text(
                  "Assign to",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                const SizedBox(height: 10),
                if (state is TaskLoadingState)
                  const Center(child: CircularProgressIndicator())
                else if (employees.isEmpty)
                  const Text("No employees found.")
                else
                  StatefulBuilder(
                    builder: (context, setState) => SizedBox(
                      height: 80,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: employees.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final employee = employees[index];
                          final isSelected = selectedEmployeeId == employee.id;

                          return GestureDetector(
                            onTap: () => setState(
                              () => selectedEmployeeId = employee.id,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: isSelected
                                      ? Colors.blue
                                      : Colors.grey[300],
                                  backgroundImage: employee.avatarUrl != null
                                      ? NetworkImage(employee.avatarUrl!)
                                      : null,
                                  child: employee.avatarUrl == null
                                      ? Icon(
                                          Icons.person,
                                          color: isSelected
                                              ? Colors.white
                                              : Colors.grey,
                                        )
                                      : null,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  employee.fullName ?? "Unknown",
                                  style: TextStyle(
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? Colors.blue
                                        : Colors.grey.shade700,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                const SizedBox(height: 20),

                TextField(
                  controller: deadlineController,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: "Deadline",
                    suffixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                      initialDate: DateTime.now(),
                    );
                    if (date != null) {
                      deadlineController.text =
                          "${date.year}-${date.month}-${date.day}";
                    }
                  },
                ),
                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  initialValue: selectedStatus,
                  decoration: InputDecoration(
                    labelText: "Status",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: statuses
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (value) => selectedStatus = value!,
                ),
                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  initialValue: selectedPriority,
                  decoration: InputDecoration(
                    labelText: "Priority",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: priorities
                      .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                      .toList(),
                  onChanged: (value) => selectedPriority = value!,
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: "Description",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: saveTask,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF9CAFAA),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Save Task",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
