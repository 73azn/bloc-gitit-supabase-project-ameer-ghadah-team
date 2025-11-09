part of 'manager_bloc.dart';

class ManagerState extends Equatable {
  const ManagerState();
  @override
  List<Object?> get props => [];
}

class TaskInitialState extends ManagerState {}

class TaskLoadingState extends ManagerState {}

class TaskLoadedState extends ManagerState {
  final List<TasksModel> tasks;
  final List<ProfileModel> employees;
  final bool isLoadingEmployees;

  const TaskLoadedState(
    this.tasks, {
    this.employees = const [],
    this.isLoadingEmployees = false,
  });

  TaskLoadedState copyWith({
    List<TasksModel>? tasks,
    List<ProfileModel>? employees,
    bool? isLoadingEmployees,
  }) {
    return TaskLoadedState(
      tasks ?? this.tasks,
      employees: employees ?? this.employees,
      isLoadingEmployees: isLoadingEmployees ?? this.isLoadingEmployees,
    );
  }

  @override
  List<Object?> get props => [tasks, employees, isLoadingEmployees];
}


class TaskErrorState extends ManagerState {
  final String msg;
  const TaskErrorState(this.msg);

  @override
  List<Object?> get props => [msg];
}
