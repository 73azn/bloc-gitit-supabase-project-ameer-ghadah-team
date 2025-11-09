import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get_it/get_it.dart';
import 'package:task_management/common/main_user_utils.dart';
import 'package:task_management/core/models/main_user/mainuser.dart';
import 'package:task_management/core/models/profile/profile_model.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';
import 'package:task_management/presenters/supabase/auth_service.dart';
import 'package:task_management/presenters/supabase/employee_service.dart';
import 'package:task_management/presenters/supabase/task_service.dart';

part 'manager_event.dart';
part 'manager_state.dart';

class ManagerBloc extends Bloc<ManagerEvent, ManagerState> {
  MainUser mainUser = GetIt.I.get<MainUser>();
  final TaskService service = TaskService();
  final EmployeeService employeeService = EmployeeService();

  List<ProfileModel> employees = [];

  ManagerBloc() : super(TaskInitialState()) {
    on<LoadEmployeesEvent>(_onLoadEmployees);

    on<LoadTasksEvent>(_onLoadTask);

    on<AddTaskEvent>(_onAddTask);

    on<DeleteTaskEvent>(_onDeleteTask);

    on<UpdateTaskEvent>(_onUpdateTask);

    on<ChangeTaskStatusEvent>(_onChangeStatus);
    on<LoadingManagerEvent>(_updateManagerDashBoard);

    Future<void> _onAddEmployee(
    AddEmployeeEvent event,
    Emitter<ManagerState> emit,
  ) async {
    emit(EmployeeAddingState());
    try {
      await employeeService.addEmployee(
        email: event.email,
        password: event.password,
        fullName: event.fullName,
      );

      emit(EmployeeAddedState());
      add(LoadEmployeesEvent()); 
    } catch (e) {
      emit(EmployeeErrorState(e.toString()));
    }
  }

on<DeleteEmployeeEvent>((event, emit) async {
  try {
    await employeeService.deleteEmployee(event.employeeId);
    employees.removeWhere((e) => e.id == event.employeeId);
    emit(EmployeeAddedState()); 
  } catch (e) {
    emit(EmployeeErrorState(e.toString()));
  }
});


  }

  FutureOr<void> _updateManagerDashBoard(event, emit) async {
    emit(TaskLoadingState());
    await MainUserUtils.getAllTasks();
    emit(TaskLoadedState(mainUser.tasks));
  }

  Future<void> _onLoadEmployees(
    LoadEmployeesEvent event,
    Emitter<ManagerState> emit,
  ) async {
    try {
      final data = await employeeService.fetchEmployees();
      employees = data;
      if (state is TaskLoadedState) emit(state);
    } catch (e) {
      print("Error loading employees: $e");
    }
  }

  Future<void> _onLoadTask(
    LoadTasksEvent event,
    Emitter<ManagerState> emit,
  ) async {
    emit(TaskLoadingState());
    try {
      final tasks = await service.fetchTasks();
      emit(TaskLoadedState(tasks));
    } catch (e) {
      emit(TaskErrorState(e.toString()));
    }
  }

  Future<void> _onAddTask(
    AddTaskEvent event,
    Emitter<ManagerState> emit,
  ) async {
    if (state is TaskLoadedState) {
      final currentTasks = List<TasksModel>.from(
        (state as TaskLoadedState).tasks,
      );
      try {
        final addedTask = await service.addTask(event.task);

        currentTasks.add(addedTask);

        emit(TaskLoadedState(currentTasks));

        print("✅ Task added successfully: ${addedTask.toJson()}");
      } catch (e) {
        emit(TaskErrorState(e.toString()));
        print("❌ Error adding task: $e");
      }
    } else {
      print("⚠️ Cannot add task because current state is not TaskLoadedState");
    }
  }

  Future<void> _onDeleteTask(
    DeleteTaskEvent event,
    Emitter<ManagerState> emit,
  ) async {
    if (state is TaskLoadedState) {
      final currentTasks = List<TasksModel>.from(
        (state as TaskLoadedState).tasks,
      );
      try {
        await service.deleteTask(event.id);
        currentTasks.removeWhere((t) => t.id == event.id);
        emit(TaskLoadedState(currentTasks));
      } catch (e) {
        emit(TaskErrorState(e.toString()));
      }
    }
  }

  Future<void> _onUpdateTask(
    UpdateTaskEvent event,
    Emitter<ManagerState> emit,
  ) async {
    try {
      await service.updateTask(event.updateTask.id, event.updateTask.toJson());
      add(LoadTasksEvent());
    } catch (e) {
      emit(TaskErrorState(e.toString()));
    }
  }

  Future<void> _onChangeStatus(
    ChangeTaskStatusEvent event,
    Emitter<ManagerState> emit,
  ) async {
    if (state is TaskLoadedState) {
      try {
        await service.updateTaskStatus(event.id, event.newStatus);
        add(LoadTasksEvent());
        final updatedTasks = (state as TaskLoadedState).tasks
            .map(
              (task) => task.id == event.id
                  ? task.copyWith(status: event.newStatus)
                  : task,
            )
            .toList();

        emit(TaskLoadedState(updatedTasks));
      } catch (e) {
        emit(TaskErrorState(e.toString()));
      }
    }
  }
}
