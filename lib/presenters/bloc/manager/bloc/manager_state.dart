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
  const TaskLoadedState(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

class TaskErrorState extends ManagerState {
  final String msg;
  const TaskErrorState(this.msg);

  @override
  List<Object?> get props => [msg];
}
