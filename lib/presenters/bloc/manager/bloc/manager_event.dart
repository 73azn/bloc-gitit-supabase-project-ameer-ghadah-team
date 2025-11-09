part of 'manager_bloc.dart';

class ManagerEvent extends Equatable {
  const ManagerEvent();

  @override
  List<Object?> get props => [];
}

class LoadTasksEvent extends ManagerEvent {}

class AddTaskEvent extends ManagerEvent {
  final TasksModel task;
  const AddTaskEvent(this.task);

  @override
  List<Object?> get props => [task];
}

class DeleteTaskEvent extends ManagerEvent {
  final String id;
  const DeleteTaskEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class UpdateTaskEvent extends ManagerEvent {
  final TasksModel updateTask;
  const UpdateTaskEvent(this.updateTask);

  @override
  List<Object?> get props => [updateTask];
}

class ChangeTaskStatusEvent extends ManagerEvent {
  final String id;
  final String newStatus;
  const ChangeTaskStatusEvent(this.id, this.newStatus);

  @override
  List<Object?> get props => [id, newStatus];
}

class LoadEmployeesEvent extends ManagerEvent {}

class LoadingEmployeesEvent extends ManagerEvent {}

class LoadingManagerEvent extends ManagerEvent {}

class AddEmployeeEvent extends ManagerEvent {
  final String email;
  final String password;
  final String? fullName;

  const AddEmployeeEvent({
    required this.email,
    required this.password,
    this.fullName,
  });

  @override
  List<Object?> get props => [email, password, fullName];
}

class DeleteEmployeeEvent extends ManagerEvent {
  final String employeeId;
  const DeleteEmployeeEvent(this.employeeId);

  @override
  List<Object?> get props => [employeeId];
}

