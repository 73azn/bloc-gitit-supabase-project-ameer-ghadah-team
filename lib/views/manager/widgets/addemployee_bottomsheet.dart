import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management/common/utils.dart';
import 'package:task_management/presenters/bloc/manager/bloc/manager_bloc.dart';

class AddEmployeeBottomSheet extends StatelessWidget {
  const AddEmployeeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController fullNameController = TextEditingController();

    void addEmployee() {
      final bloc = context.read<ManagerBloc>();
      bloc.add(
        AddEmployeeEvent(
          email: emailController.text.trim(),
          password: passwordController.text,
          fullName: fullNameController.text.isEmpty
              ? null
              : fullNameController.text.trim(),
        ),
      );
    }

    return BlocConsumer<ManagerBloc, ManagerState>(
      listener: (context, state) {
        if (state is EmployeeAddedState) {
          Navigator.pop(context);
          Utils.snackBar(context, "✅ Employee added successfully",);
        } else if (state is EmployeeErrorState) {
          Utils.snackBar(
            context,
            " ${state.msg}",
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is EmployeeAddingState;

        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Add Employee",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: fullNameController,
                  decoration: const InputDecoration(labelText: "Full Name"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: "Email"),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Password"),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : addEmployee,
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text("Add Employee"),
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
